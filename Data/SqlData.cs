using PartialProject.Database;
using PartialProject.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PartialProject.Data
{
    public class SqlData : ISqlData
    {
        private ISqlDataAccess _db;
        private const string connectionStringName = "SqlDb";

        public SqlData(ISqlDataAccess db)
        {
            _db = db;
        }

        public UserModel Authenticate(string username, string password)
        {
            UserModel result = _db.LoadData<UserModel, dynamic>("dbo.spUsers_Authenticate",
                                                                new { username, password },
                                                                connectionStringName,
                                                                true).FirstOrDefault();
            return result;
        }

        public void Register(string username, string firstName, string lastName, string password)
        {
            _db.SaveData<dynamic>(
                "dbo.spUsers_Register",
                new { username, firstName, lastName, password },
                connectionStringName,
                true);
        }

        public void AddInventory(InvModel inv)
        {
            _db.SaveData("spInventory_Insert", new { inv.Name, inv.Code, inv.Brand, inv.UnitPrice },
                connectionStringName, true);
        }

        public List<ListInvModel> ListInvs()
        {
            return _db.LoadData<ListInvModel, dynamic>("dbo.spInventory_List", new { }, connectionStringName, true).ToList();
        }


    }
}
