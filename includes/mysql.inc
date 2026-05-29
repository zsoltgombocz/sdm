// BlueG MySQL R41 - with R39 API compatibility shims

#if defined _mysql_included
    #endinput
#endif
#define _mysql_included

#pragma library mysql

// R41 log level enum
enum E_LOGLEVEL {
    NONE    = 0,
    ERROR   = 1,
    WARNING = 2,
    DEBUG   = 4,
    ALL     = 7
}

// R39 log level aliases
#define LOG_NONE    (E_LOGLEVEL:0)
#define LOG_ERROR   (E_LOGLEVEL:1)
#define LOG_WARNING (E_LOGLEVEL:2)
#define LOG_DEBUG   (E_LOGLEVEL:4)
#define LOG_ALL     (E_LOGLEVEL:7)
#define LOG_TYPE_TEXT (1)
#define LOG_TYPE_HTML (2)

// Tags
enum MySQL {}
enum Cache {}
enum MySQLOpt {}

#define MYSQL_DEFAULT_HANDLE MySQL:1

// ─── R41 natives ────────────────────────────────────────────────────────────

native mysql_log(E_LOGLEVEL:loglevel = (E_LOGLEVEL:1));
native MySQL:mysql_connect(const host[], const user[], const password[], const database[], MySQLOpt:option_id = MySQLOpt:0);
native mysql_close(MySQL:handle = MYSQL_DEFAULT_HANDLE);
native mysql_errno(MySQL:handle = MYSQL_DEFAULT_HANDLE);
native mysql_tquery(MySQL:handle, const query[], const callback[] = "", const format[] = "", {Float,_}:...);
native mysql_format(MySQL:handle, output[], max_len, const format[], {Float,_}:...);
native cache_get_row_count(&destination);
native cache_get_value_name(row_idx, const column_name[], destination[], max_len);
native cache_get_value_name_int(row_idx, const column_name[], &destination);
native cache_get_value_name_float(row_idx, const column_name[], &Float:destination);
native cache_insert_id();
native Cache:cache_save();
native cache_delete(Cache:cache_id);
native cache_set_active(Cache:cache_id);
native bool:cache_is_valid(Cache:cache_id);

// ─── R39 → R41 compatibility shims ──────────────────────────────────────────

// cache_get_row_count() → cache_get_row_count(&n)
stock _r39_row_count() { new n; cache_get_row_count(n); return n; }
#define cache_get_row_count() _r39_row_count()

// cache_get_field_content(row, field, dest, handle, maxlen) → cache_get_value_name(row, field, dest, maxlen)
#define cache_get_field_content(%0,%1,%2,%3,%4) cache_get_value_name(%0,%1,%2,%4)

// cache_get_field_content_int(row, field) → cache_get_value_name_int(row, field, &val)
stock _r39_fcint(row, const field[]) { new v; cache_get_value_name_int(row, field, v); return v; }
#define cache_get_field_content_int(%0,%1) _r39_fcint(%0,%1)

// cache_get_field_content_float(row, field) → cache_get_value_name_float(row, field, &val)
stock Float:_r39_fcfloat(row, const field[]) { new Float:v; cache_get_value_name_float(row, field, v); return v; }
#define cache_get_field_content_float(%0,%1) _r39_fcfloat(%0,%1)
