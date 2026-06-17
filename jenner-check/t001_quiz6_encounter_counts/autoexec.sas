options obs=100;

/* ------------------------------------------------------------------ *
 * Bundle setup (jenner-check):
 * The original script reads epi.Nencounter from an external course
 * library (libname epi "Z:\EPI5143\Code"), which is not part of the
 * repository. To exercise the student's analysis logic in isolation,
 * this autoexec builds a small in-memory NENCOUNTER table with the
 * same columns the script reads:
 *   EncPatWID        - patient identifier
 *   EncWID           - encounter identifier
 *   EncStartDtm      - encounter start datetime
 *   EncVisitTypeCd   - encounter type (INPT / EMERG / OUTP)
 * The shape mirrors the course table; values are synthetic. A couple
 * of 2002/2004 encounters are included so the year(datepart(...))=2003
 * filter in the script does real work.
 * ------------------------------------------------------------------ */
libname epi ".";

data epi.Nencounter;
  length EncVisitTypeCd $5;
  format EncStartDtm datetime20.;
  input EncPatWID EncWID EncStartDtm :datetime20. EncVisitTypeCd $;
  datalines;
1001 50001 02JAN2003:08:15:00 INPT
1001 50002 14MAR2003:10:00:00 EMERG
1001 50003 20NOV2002:09:30:00 INPT
1002 50004 05FEB2003:13:45:00 EMERG
1002 50005 06FEB2003:14:10:00 EMERG
1003 50006 11JUL2003:07:00:00 INPT
1003 50007 12JUL2003:18:20:00 OUTP
1004 50008 22SEP2003:11:11:00 EMERG
1004 50009 23SEP2003:12:00:00 INPT
1004 50010 24SEP2003:09:05:00 EMERG
1005 50011 30DEC2002:23:00:00 INPT
1006 50012 01APR2003:08:00:00 OUTP
1006 50013 02APR2003:08:30:00 EMERG
1007 50014 15MAY2003:16:45:00 INPT
1007 50015 16MAY2003:17:00:00 INPT
1008 50016 19AUG2003:06:20:00 EMERG
1009 50017 03MAR2004:10:10:00 EMERG
1009 50018 10OCT2003:14:00:00 INPT
1010 50019 25JUN2003:19:30:00 EMERG
1010 50020 26JUN2003:20:00:00 OUTP
;
run;
