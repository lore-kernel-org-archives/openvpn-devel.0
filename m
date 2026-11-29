Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FCE606A323
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 19:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MGp71GVn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=V0mJ2lnS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JeyTZbdX;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JDYZ908n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+Qc28udv/QukUOhXbY7DIi0Bu15e1JHSrKq9exhvJzY=; b=MGp71GVno7ADkpN7J2a0o6vPla
	zlbiW8uewp1eovbVaIaG9w2n+N71ehYoDLv2qUoy/rKB4zTKImyvIEjhLPR+Enfd9Lyuxx7HtD8r0
	Iuc5oBN0IrFzVyBmIN28HRHUR3SJjhrkQtbGdZXljkzqXRE3wvuU7tUgOdyxp/Ky2wk0=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXkbk-0000000069l-43Jv;
	Sun, 29 Nov 2026 19:30:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXkbj-0000000069d-2Wv1
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 19:30:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+x+no7pEENSNsRWmIRw5GQwbKt5Da5zcA2V+cYT4XQY=; b=V0mJ2lnS6FjKi1RkFkU2FL3EGC
 5UevREakS1wnJaWNO8DftEOSyuK8aZ5I8GNZfZNf+exF2ywl9Yqtxc1be+AwvJHiFGqNboOmpx8Qf
 39tujHCAX3ZU5V2VuxB424jgE6AOC1KUS71ForgLX0+TxDLu++/jMOfdt1Q54r3VuvlM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+x+no7pEENSNsRWmIRw5GQwbKt5Da5zcA2V+cYT4XQY=; b=JeyTZbdXaMdkcR6Cg1xkP3nauX
 0N3J5/QP0zG1V/7YLQBR8sHngFe2bbnBZ1GSzhU5T6srxJa4am4MTpxca099bDO1z2c9RlppUU9tu
 OVwVVAP/jTfg+k0l77pwCjYhZ0zvQNG8riS9YbfS05Zq9KdQ2zpCE7wCkISWz9YvpqiI=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXkbh-000000007aO-3nlb for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 19:30:43 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso74497845e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 11:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795980635; x=1796585435; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+x+no7pEENSNsRWmIRw5GQwbKt5Da5zcA2V+cYT4XQY=;
 b=JDYZ908nKVC0j6F5EOnSYGbte3qqWr+AIYooI3v8FHEpDby7dJwLknogUoMUrvoI4s
 dQcJwid45DtK1GDI/k2ooskzXkzvyIUsqV1o6pbToXnK7hFp9qgkYS8OyJBW1aYDJVEs
 NhjFclklaeETvnHGP79MpPpVIc1LjrDh3d6q3HR4sR1uDfFIr6K1P39hcvxSERII75tn
 5uLL66nTo2Mga4kNpG1OZx37z2tqBR/QAQm3NuU7E95NG/TCpDBGChD+rYZgAj7+JGiQ
 Gx3OjbWxuDZvDWgjABjMniSZL9FeTfpFzKNlqs4p3h5xDPKtN9tuFDT+zjKIJQdok/Mm
 SZYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795980635; x=1796585435;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=+x+no7pEENSNsRWmIRw5GQwbKt5Da5zcA2V+cYT4XQY=;
 b=ofwz+zN1yxBvIqCM67nJ7ozhgJXfaHyfuXLbX1yPT07FLhMepEacs7n+LRMfbvu+D6
 0x6Me8QnNwASKfO7DisAg+lksP5klpjxwtxrqKock65o+dj4cKU1He5XdeQaCpFN5aMq
 YVLeL+CG2+a6nGLHxkXQzujK43BKevDyC29/Ry8fBVDjemz7WSlJOBcbnx0LS06/ZZAp
 tGV811pyc0lGMCo0kFeHdvPIjLuiqa0d700kyqHlhokAS2RS6JMgl8x5GhqBFV8DMk5A
 n5Tk7G9bRRfviKiEDjP5TNavYydAM32ocVjxYKEaNWarPVI6CMYzlGoNLEb/X9hVxcns
 9ZJA==
X-Forwarded-Encrypted: i=1;
 AL+hErGDC+KZz/kB5qpN4EYD2ooA0/EhCZC7KnZKpYpm1/37M6LjSch14Gf7gDiseKlC3Dou8IS+QDOJFboB7Np9@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+Il7kRAJIxZw620FBgTdfNLcQbtiOeiaU1KrJTH0U/EcoFtZBi
 aAovz15dFm12pyhHnbWm2zExFTeRFIaZGgRwZEJqZYIAFcAy8P7vhjzOa4wq7Ecl+FidsMviejB
 akZ4Azz2B9HNNC4CF8abQZ5lodk4baBEzl58+ibSAZyGGehzN7Q2u/eaMqsuHh6CpCKMj
X-Gm-Gg: AZFdTZeLkrhLtVtGgalg6DndyzQClkQS1KbAsbnlkcY7rJ6ZGo+tU5OlLHHUJzh+1WS
 /gfyVkL1DXni5nJyGk83Z8nIZMLB91RhpJVuJBIOp0jjlrJu72WkgHTurMvxvPOkL/MnrkOoYwM
 8tDu3Cdm4eusacwdCHJMbp1Th4+C1/jUTwt2lKEv3c66ZyYm7YQARPUFfgXC8hOCBz9BGpfznKU
 HoaeeHT1JkxGPtE/2etv43zMGpPW0A2sFSzg0hxprWem7f8L0RwziDdChhkrd2N1rcf0urGxJYz
 BfxRxCpNdrW3+Ar69+kGwtHacXNx8l6LBudrjwncWPXPpVpRiPfe0esJp0aqUbgjdi2IcCSuHXj
 6QADvtrwvSkCY4Ar/oOEOMPZwqkA4GzXRnHWy4EJD2GVJETKVK5XhGcboJTGs6x3YyFOTJlmqMN
 NAmjYt9zMTo8kpdLvFIWYShE1J8w5U5UqZYkpJ08+HCUB/n323050Eg51cQW12E0ZMmSHuIkNxP
 3fllSm4ZcmVkLmTGs9Gkd/OVtnD8PIU0N6LJGTL9DrKytHIdchSvmJgAZqT72E1Dh1SpTR47faD
 cbRk49ay0JOFCTdtBwSddQmSTl2Rku0KZfGLGL00Vs2cdO/iZ8m9YqsvrPBgKxYbfkIBBJTOihJ
 YLQ5Xr9dxFDC/EP3JS5RRnl/gpUVaVpFwYO9IbVw9ap2Lngqy8a9hUihmeb4XekfoNXCDC9GcRS
 qacx5TfSWvsTdj3enVP0kz8PmnaYiTokcmnepJ
X-Received: by 2002:a05:600c:4e0d:b0:4bb:69b2:d3b3 with SMTP id
 5b1f17b1804b1-4bb8881eea5mr618286145e9.27.1795980635183; 
 Sun, 29 Nov 2026 11:30:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8849e598sm872117935e9.8.2026.11.29.11.30.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 11:30:34 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 19:30:34 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 7
X-Gerrit-Change-Id: I3e6043178935fdd05e6ea78c411dac5decb7ac64
X-Gerrit-Change-Number: 2153
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2153?usp=email>
X-Gerrit-Commit: 51239ebf6948bf16fb9cfef0d6e0ec41218d9c84
In-Reply-To: <gerrit.1794074511000.I3e6043178935fdd05e6ea78c411dac5decb7ac64@gerrit.openvpn.net>
References: <gerrit.1794074511000.I3e6043178935fdd05e6ea78c411dac5decb7ac64@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDc0NTExMDAwLkkzZTYwNDMxNzg5MzVmZGQwNWU2ZWE3OGM0MTFkYWM1ZGVjYjdhYzY0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3f342371b5d95fabefa4165067e0addba3fc04ca-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXkbh-000000007aO-3nlb
Subject: [Openvpn-devel] [S] Change in openvpn[master]: networking_freebsd:
 fix route command and return value details
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4971976786823562112=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4971976786823562112==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="w7NX9nIdrXE="; charset=UTF-8

--w7NX9nIdrXE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2153?usp=3Demail )

Change subject: networking_freebsd: fix rou=
te command and return value details
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

networking_freebsd: fix route command and return val=
ue details

- Return -1 on failure, as networking=2Eh documents, instead of=
 1=2E
- Add the interface as scope to link-local IPv6 gateways=2E
- Use "de=
lete" and "-inet6", as route=2Ec does=2E DragonFly's route(8)
  has no "del=
" or "-6"=2E

All current callers (DCO iroutes) ignore the return value=2E
=

Change-Id: I3e6043178935fdd05e6ea78c411dac5decb7ac64
Signed-off-by: Razvan=
 Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Gert Doering <gert@greenie=2Emu=
c=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2153
Message=
-Id: <20261121174810=2E12250-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2E=
mail-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg41771=2Ehtml
=
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/net=
working_freebsd=2Ec
1 file changed, 22 insertions(+), 24 deletions(-)




d=
iff --git a/src/openvpn/networking_freebsd=2Ec b/src/openvpn/networking_fre=
ebsd=2Ec
index 8ba6326=2E=2Eabcc026 100644
--- a/src/openvpn/networking_fre=
ebsd=2Ec
+++ b/src/openvpn/networking_freebsd=2Ec
@@ -12,30 +12,26 @@
 net_=
route_v4(const char *op, const in_addr_t *dst, int prefixlen, const in_addr=
_t *gw,
              const char *iface, int table, int metric)
 {
-    cha=
r buf1[INET_ADDRSTRLEN], buf2[INET_ADDRSTRLEN];
-    in_addr_t _dst, _gw;
+=
    char buf[INET_ADDRSTRLEN];
+    in_addr_t _dst =3D ntohl(*dst);
     st=
ruct argv argv =3D argv_new();
 
     ASSERT(gw || iface);
 
-    _dst =3D =
ntohl(*dst);
-
     /* if we have a gateway (GW !=3D NULL) install route to=
 gateway IP
      * if not, install "connected" route to interface
      * =
(needed to make 'ifconfig-push IPs outside server subnet' work)
      */
+ =
   argv_printf(&argv, "%s %s -net %s/%d", ROUTE_PATH, op,
+                =
inet_ntop(AF_INET, &_dst, buf, sizeof(buf)), prefixlen);
     if (gw)
     =
{
-        _gw =3D ntohl(*gw);
-        argv_printf(&argv, "%s %s -net %s/%=
d %s", ROUTE_PATH, op,
-                    inet_ntop(AF_INET, &_dst, buf1,=
 sizeof(buf1)), prefixlen,
-                    inet_ntop(AF_INET, &_gw, bu=
f2, sizeof(buf2)));
+        in_addr_t _gw =3D ntohl(*gw);
+        argv_pr=
intf_cat(&argv, "%s", inet_ntop(AF_INET, &_gw, buf, sizeof(buf)));
     }
 =
    else
     {
-        argv_printf(&argv, "%s %s -net %s/%d -iface %s", R=
OUTE_PATH, op,
-                    inet_ntop(AF_INET, &_dst, buf1, sizeof(=
buf1)), prefixlen,
-                    iface);
+        argv_printf_cat(&a=
rgv, "-iface %s", iface);
     }
     /* without -fib, route(8) uses the FI=
B of the process */
     if (table >=3D 0)
@@ -48,14 +44,14 @@
 
     argv_=
free(&argv);
 
-    return (!status);
+    return status ? 0 : -1;
 }
 
 st=
atic int
 net_route_v6(const char *op, const struct in6_addr *dst, int pref=
ixlen, const struct in6_addr *gw,
              const char *iface, int tabl=
e, int metric)
 {
-    char buf1[INET6_ADDRSTRLEN], buf2[INET6_ADDRSTRLEN];=

+    char buf[INET6_ADDRSTRLEN];
     struct argv argv =3D argv_new();
 
 =
    ASSERT(gw || iface);
@@ -64,30 +60,32 @@
      * if not, install "conne=
cted" route to interface
      * (needed to make 'ifconfig-push IPs outside=
 server subnet' work)
      */
-    if (gw)
+    argv_printf(&argv, "%s %s =
-inet6 %s/%d", ROUTE_PATH, op,
+                inet_ntop(AF_INET6, dst, bu=
f, sizeof(buf)), prefixlen);
+    if (gw && iface && IN6_IS_ADDR_LINKLOCAL(=
gw))
     {
-        argv_printf(&argv, "%s -6 %s -net %s/%d %s", ROUTE_PAT=
H, op,
-                    inet_ntop(AF_INET6, dst, buf1, sizeof(buf1)), p=
refixlen,
-                    inet_ntop(AF_INET6, gw, buf2, sizeof(buf2)))=
;
+        /* a link-local gateway needs the interface as scope */
+       =
 argv_printf_cat(&argv, "%s%%%s", inet_ntop(AF_INET6, gw, buf, sizeof(buf))=
, iface);
+    }
+    else if (gw)
+    {
+        argv_printf_cat(&argv, "=
%s", inet_ntop(AF_INET6, gw, buf, sizeof(buf)));
     }
     else
     {
- =
       argv_printf(&argv, "%s -6 %s -net %s/%d -iface %s", ROUTE_PATH, op,
=
-                    inet_ntop(AF_INET6, dst, buf1, sizeof(buf1)), prefixle=
n,
-                    iface);
+        argv_printf_cat(&argv, "-iface %s"=
, iface);
     }
     if (table >=3D 0)
     {
         argv_printf_cat(&ar=
gv, "-fib %d", table);
     }
 
-
     argv_msg(M_INFO, &argv);
     bool s=
tatus =3D openvpn_execve_check(&argv, NULL, 0, "ERROR: FreeBSD route comman=
d failed");
 
     argv_free(&argv);
 
-    return (!status);
+    return s=
tatus ? 0 : -1;
 }
 
 int
@@ -108,14 +106,14 @@
 net_route_v4_del(const ope=
nvpn_net_ctx_t *ctx, const in_addr_t *dst, int prefixlen, const in_addr_t *=
gw,
                  const char *iface, int table, int metric)
 {
-    ret=
urn net_route_v4("del", dst, prefixlen, gw, iface, table, metric);
+    ret=
urn net_route_v4("delete", dst, prefixlen, gw, iface, table, metric);
 }
 
=
 int
 net_route_v6_del(const openvpn_net_ctx_t *ctx, const struct in6_addr =
*dst, int prefixlen,
                  const struct in6_addr *gw, const cha=
r *iface, int table, int metric)
 {
-    return net_route_v6("del", dst, pr=
efixlen, gw, iface, table, metric);
+    return net_route_v6("delete", dst,=
 prefixlen, gw, iface, table, metric);
 }
 
 #endif /* if defined(TARGET_FR=
EEBSD) */

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/21=
53?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged=

Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I3e6043178=
935fdd05e6ea78c411dac5decb7ac64
Gerrit-Change-Number: 2153
Gerrit-PatchSet:=
 7
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Review=
er: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering=
 <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>

--w7NX9nIdrXE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2153?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">networking_freebsd: fix route comm=
and and return value details<br><br>- Return -1 on failure, as networking=
=2Eh documents, instead of 1=2E<br>- Add the interface as scope to link-loc=
al IPv6 gateways=2E<br>- Use &quot;delete&quot; and &quot;-inet6&quot;, as =
route=2Ec does=2E DragonFly&#39;s route(8)<br>  has no &quot;del&quot; or &=
quot;-6&quot;=2E<br><br>All current callers (DCO iroutes) ignore the return=
 value=2E<br><br>Change-Id: I3e6043178935fdd05e6ea78c411dac5decb7ac64<br>Si=
gned-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Ger=
t Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>Gerrit URL: https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2153<br>Message-Id: &lt;20261121174810=2E12250-1-g=
ert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn=
-devel@lists=2Esourceforge=2Enet/msg41771=2Ehtml<br>Signed-off-by: Gert Doe=
ring &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/networking_fre=
ebsd=2Ec<br>1 file changed, 22 insertions(+), 24 deletions(-)<br><br></pre>=

<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><s=
pan>diff --git a/src/openvpn/networking_freebsd=2Ec b/src/openvpn/networkin=
g_freebsd=2Ec</span><br><span>index 8ba6326=2E=2Eabcc026 100644</span><br><=
span>--- a/src/openvpn/networking_freebsd=2Ec</span><br><span>+++ b/src/ope=
nvpn/networking_freebsd=2Ec</span><br><span>@@ -12,30 +12,26 @@</span><br><=
span> net_route_v4(const char *op, const in_addr_t *dst, int prefixlen, con=
st in_addr_t *gw,</span><br><span>              const char *iface, int tabl=
e, int metric)</span><br><span> {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-    char buf1[INET_ADDRSTRLEN], buf2[INET_ADDRSTRLEN];</span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    in_addr_t _dst, _gw;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    char buf[INET_ADDRSTR=
LEN];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    in_addr_t =
_dst =3D ntohl(*dst);</span><br><span>     struct argv argv =3D argv_new();=
</span><br><span> </span><br><span>     ASSERT(gw || iface);</span><br><spa=
n> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    _dst =3D ntohl=
(*dst);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><sp=
an>     /* if we have a gateway (GW !=3D NULL) install route to gateway IP<=
/span><br><span>      * if not, install &quot;connected&quot; route to inte=
rface</span><br><span>      * (needed to make &#39;ifconfig-push IPs outsid=
e server subnet&#39; work)</span><br><span>      */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%s %s -n=
et %s/%d&quot;, ROUTE_PATH, op,</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+                inet_ntop(AF_INET, &amp;_dst, buf, sizeof(buf))=
, prefixlen);</span><br><span>     if (gw)</span><br><span>     {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-        _gw =3D ntohl(*gw);</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        argv_printf(&amp;=
argv, &quot;%s %s -net %s/%d %s&quot;, ROUTE_PATH, op,</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-                    inet_ntop(AF_INET, &am=
p;_dst, buf1, sizeof(buf1)), prefixlen,</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-                    inet_ntop(AF_INET, &amp;_gw, buf2, si=
zeof(buf2)));</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
  in_addr_t _gw =3D ntohl(*gw);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        argv_printf_cat(&amp;argv, &quot;%s&quot;, inet_ntop(AF=
_INET, &amp;_gw, buf, sizeof(buf)));</span><br><span>     }</span><br><span=
>     else</span><br><span>     {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-        argv_printf(&amp;argv, &quot;%s %s -net %s/%d -iface %s=
&quot;, ROUTE_PATH, op,</span><br><span style=3D"color: hsl(0, 100%, 40%);"=
>-                    inet_ntop(AF_INET, &amp;_dst, buf1, sizeof(buf1)), pr=
efixlen,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             =
       iface);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   argv_printf_cat(&amp;argv, &quot;-iface %s&quot;, iface);</span><br><spa=
n>     }</span><br><span>     /* without -fib, route(8) uses the FIB of the=
 process */</span><br><span>     if (table &gt;=3D 0)</span><br><span>@@ -4=
8,14 +44,14 @@</span><br><span> </span><br><span>     argv_free(&amp;argv);=
</span><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
 return (!status);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
   return status ? 0 : -1;</span><br><span> }</span><br><span> </span><br><=
span> static int</span><br><span> net_route_v6(const char *op, const struct=
 in6_addr *dst, int prefixlen, const struct in6_addr *gw,</span><br><span> =
             const char *iface, int table, int metric)</span><br><span> {</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-    char buf1[INET6_ADD=
RSTRLEN], buf2[INET6_ADDRSTRLEN];</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+    char buf[INET6_ADDRSTRLEN];</span><br><span>     struct a=
rgv argv =3D argv_new();</span><br><span> </span><br><span>     ASSERT(gw |=
| iface);</span><br><span>@@ -64,30 +60,32 @@</span><br><span>      * if no=
t, install &quot;connected&quot; route to interface</span><br><span>      *=
 (needed to make &#39;ifconfig-push IPs outside server subnet&#39; work)</s=
pan><br><span>      */</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-    if (gw)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    arg=
v_printf(&amp;argv, &quot;%s %s -inet6 %s/%d&quot;, ROUTE_PATH, op,</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+                inet_ntop(A=
F_INET6, dst, buf, sizeof(buf)), prefixlen);</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+    if (gw &amp;&amp; iface &amp;&amp; IN6_IS_ADDR=
_LINKLOCAL(gw))</span><br><span>     {</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        argv_printf(&amp;argv, &quot;%s -6 %s -net %s/%d %=
s&quot;, ROUTE_PATH, op,</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-                    inet_ntop(AF_INET6, dst, buf1, sizeof(buf1)), prefix=
len,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                 =
   inet_ntop(AF_INET6, gw, buf2, sizeof(buf2)));</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        /* a link-local gateway needs the inte=
rface as scope */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
      argv_printf_cat(&amp;argv, &quot;%s%%%s&quot;, inet_ntop(AF_INET6, gw=
, buf, sizeof(buf)), iface);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+    }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    e=
lse if (gw)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+        argv_printf_ca=
t(&amp;argv, &quot;%s&quot;, inet_ntop(AF_INET6, gw, buf, sizeof(buf)));</s=
pan><br><span>     }</span><br><span>     else</span><br><span>     {</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-        argv_printf(&amp;ar=
gv, &quot;%s -6 %s -net %s/%d -iface %s&quot;, ROUTE_PATH, op,</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-                    inet_ntop(AF_I=
NET6, dst, buf1, sizeof(buf1)), prefixlen,</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-                    iface);</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+        argv_printf_cat(&amp;argv, &quot;-ifac=
e %s&quot;, iface);</span><br><span>     }</span><br><span>     if (table &=
gt;=3D 0)</span><br><span>     {</span><br><span>         argv_printf_cat(&=
amp;argv, &quot;-fib %d&quot;, table);</span><br><span>     }</span><br><sp=
an> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span>=
     argv_msg(M_INFO, &amp;argv);</span><br><span>     bool status =3D open=
vpn_execve_check(&amp;argv, NULL, 0, &quot;ERROR: FreeBSD route command fai=
led&quot;);</span><br><span> </span><br><span>     argv_free(&amp;argv);</s=
pan><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-    re=
turn (!status);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
return status ? 0 : -1;</span><br><span> }</span><br><span> </span><br><spa=
n> int</span><br><span>@@ -108,14 +106,14 @@</span><br><span> net_route_v4_=
del(const openvpn_net_ctx_t *ctx, const in_addr_t *dst, int prefixlen, cons=
t in_addr_t *gw,</span><br><span>                  const char *iface, int t=
able, int metric)</span><br><span> {</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-    return net_route_v4(&quot;del&quot;, dst, prefixlen, gw,=
 iface, table, metric);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    return net_route_v4(&quot;delete&quot;, dst, prefixlen, gw, iface, =
table, metric);</span><br><span> }</span><br><span> </span><br><span> int</=
span><br><span> net_route_v6_del(const openvpn_net_ctx_t *ctx, const struct=
 in6_addr *dst, int prefixlen,</span><br><span>                  const stru=
ct in6_addr *gw, const char *iface, int table, int metric)</span><br><span>=
 {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return net_rout=
e_v6(&quot;del&quot;, dst, prefixlen, gw, iface, table, metric);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    return net_route_v6(&quot;=
delete&quot;, dst, prefixlen, gw, iface, table, metric);</span><br><span> }=
</span><br><span> </span><br><span> #endif /* if defined(TARGET_FREEBSD) */=
</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2153?usp=3Demail">change 2153</a>=2E To unsubscribe, or for h=
elp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://s=
chema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"ht=
tp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2153?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: merged </div>
<div style=3D"display:none"> Gerrit-Project: openvp=
n </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div sty=
le=3D"display:none"> Gerrit-Change-Id: I3e6043178935fdd05e6ea78c411dac5decb=
7ac64 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2153 </div>=

<div style=3D"display:none"> Gerrit-PatchSet: 7 </div>
<div style=3D"displ=
ay:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2E=
net&gt; </div>

</body></html>
--w7NX9nIdrXE=--


--===============4971976786823562112==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4971976786823562112==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4971976786823562112==--

