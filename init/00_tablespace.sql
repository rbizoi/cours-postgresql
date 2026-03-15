/*==============================================================*/
/* psql -d postgres -U postgres -f init_database.sql            */
/*==============================================================*/

/*==============================================================*/
/* tablespaces: dtb_tran itb_tran dtb_star itb_star             */
/*==============================================================*/
create tablespace dtb_star owner stagiaire location '/tablespaces/cours/dtb_star';
create tablespace dtb_tran owner stagiaire location '/tablespaces/cours/dtb_tran';
create tablespace itb_star owner stagiaire location '/tablespaces/cours/itb_star';
create tablespace itb_tran owner stagiaire location '/tablespaces/cours/itb_tran';
