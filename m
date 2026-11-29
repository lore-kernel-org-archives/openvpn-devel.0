Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6912606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 19:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lrzpKqZ1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=G/n5W785;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=O+ZYAbOY;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JtcBMUi4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gAcwDJJqm0Jgmxf52d3Sjbm9dbaJKRiT6WN1asMybpQ=; b=lrzpKqZ10xQemoRutTW2/fgsl1
	jMDfc+F6fmV4vhmWHMIT447z/MHcjLMIVg6qqdwP2Osbu1gpBFILrwz5A8sGAisK2MjNp9utjHo+d
	8lREa2E/2ai660hq8NgF66puBkKU34RnaAEeyRgcF6MlDPWAY76IBNqm4lhg1VsvITg8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXkbk-000000000Yh-2AGM;
	Sun, 29 Nov 2026 19:30:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXkbi-000000000Ya-3Bdz
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 19:30:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JsrUvwem+bBWp31l5Et69caBtqhkf6UR8QjFzYFoD8A=; b=G/n5W785kQ6zLQIP/Le8Y/BXGd
 49Ya883/1q/CfyJi9R7KLOxLX6ZZ8ZkyXyjUPQOW2QlHHQwOYxgoQAROv9zJ07tHgKop/OIJD5OGZ
 0nDViP/jPVlQw3QyOCyR4HLPDnBtcmSgITUYrw8ginoNSvKL3AcrELActe7Sq2mNtDr0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=JsrUvwem+bBWp31l5Et69caBtqhkf6UR8QjFzYFoD8A=; b=O+ZYAbOY4do7OZwuiEhB+XI9DZ
 M++2xQ/NqIhd7WQlyAF556ajU8lHZFmbWnYNgSd3Aow1ndfZIPcUtBG/W0v7astdOTHXFb5v1YmVG
 s8ghH2v6mWwE4hKq/DruqJd/EsY8Gu06NwbfpTN8g865iWiIObYGGBzrPMwyeXB+Fscc=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXkbh-000000006Vo-0rxn for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 19:30:42 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso346952f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 11:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795980635; x=1796585435; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JsrUvwem+bBWp31l5Et69caBtqhkf6UR8QjFzYFoD8A=;
 b=JtcBMUi47iNILXux95+61We6scakEVQ4ro7G8HWdX5psinflQrx/B1InM6e3R0ogCH
 KSOiU7AfdDkoMqid7h+UMth1vq8lrqiX+V8+NwuXblL+gzeePtBlDNFw8UJxlDrpcPrN
 ewAn5ya3efHP7i5Q7pJJuEk2Qq7kZ14603fOj8iAgYf0B+GwquTtURjhcpa1oKPwWrP+
 6trUVlrE+DtSi83Tj+oczTc0EQlOAfTj6liYuL+ir4AoleJZbb3sLSONRbCvd4qMS6ht
 nOaeqAeDINmgF37MMrf8R/d4XowKHSq3e2Y1LSrP757H80Bq4h6UPsI87IhNUN7WFIY8
 9f7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795980635; x=1796585435;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=JsrUvwem+bBWp31l5Et69caBtqhkf6UR8QjFzYFoD8A=;
 b=z/yL5l9JdXAdU//7ZQ5xo0oEnGNezBp89eqM6ejClTC0amLOhbiT6FXcnIa27nzNpe
 7MmtIYQIRoNlxHEg6QGBHKPyRNuSS/TBTXicKOMD4gAQiiMf4uP/HO1/CcYutk2DF2nV
 gZKmq/0VdY9vwrUBpU8xeClTgrXqB+CgmrAaMxL6EVYStQwvLY4VLnu1GmIXf3VkyIus
 KNf8SHImrMLRK0JUVACn+/2QNpOVRmwTpPCO8E6ie4Ue2ksMFoASBdVzwW5P6Yg7pwOR
 P8ASqHGcE1HXnsGGVlZK7L0zW6g90+W1L8SVZWiHn3BqnpWZvsEpYKdBfJlIlXBfFWbG
 M7kA==
X-Gm-Message-State: APuU4Z8J5yZBIMHhd892Hp76w52N6r3NSR7gFe76tBSBpWqPaP19VghT
 /G3s7n5AW6f/BlXNzazQm/V1s4y6W+Lx1fY2OMi47DJ94JqH/KzFujoMYmiP9Nl+jFdJBeHM77Y
 pklefnsvSiOaZ4RUZPDBo3sMqGFylZO8TR9WC/BIUTaPz6j+vxCQ4oTea5P1AnRif3wdc
X-Gm-Gg: AZFdTZe7MqXVAQh1k8evSxNkxMrzgTmXOtDalXO/ib88CVZNdEpP2FOVygRImi4YsI3
 FxoFc86E0C+UsNPPTQ1QT3mQVKJMBs9jXnDPfurAXaX2ya0400ta4dFhN8hT8sH6sp8DGkdQzua
 hFm/vKAL2CbZS18KRlI8TEBPGZ2DdmSbMYLDKe4Krg6b8w3/nCa4QfmbXftn+xIPNNe9G81S03w
 gRVyA2RgJ9ACOK9CBY4ntJwR/qUC1WPSHQDi4c6pH4plIWsg2GJ2uO4/DXjizhevNBRQAahv25M
 o2LKTxOghVyI3PAzyNfF9RvjrJt85G3muvmO0BOjA2SWmOZtygkzs6IxuwFORbOxsGLNaqZOA0v
 A/VDaZv2Dp+kMFbTvg9yUvYeDZFesmUGBKod08yfCZYgUkgn5km5+4mTvHYT1eS2gfD5cYtFrwc
 KfB6S8myCJ0jhMyT31+hTKs/V8M0O9iYIn3zMLvU5QYb6Yx1yjT4Sw5lAIvlRkcuvXwzqbk0Bhq
 N9KqnUNE5enM7GbNwpgKxkXum3z8hnEWJiG82qJaGP1W2cClSnhqoLgvLJtIv2QfDr+iE4C1EJn
 oM1U3LVLXumZNbZ181xsapSuecciSg6SyTABFWiSLwAglBNxGO3k+pn3HdkTnDvwN4TgE4zg6HI
 rWS6v02L5EC9tbhMmfxIRAnq+nMeI2uDKuLD4JDqShwckvgZsQwFhxWL3LgsOpaVMhxmk13f8gP
 dOJo88RjUhw0uaCds=
X-Received: by 2002:a05:6000:4381:b0:4a7:e4c7:2795 with SMTP id
 ffacd0b85a97d-4bb965c79f4mr27821478f8f.36.1795980634422; 
 Sun, 29 Nov 2026 11:30:34 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b70c05b9desm35548754f8f.54.2026.11.29.11.30.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 11:30:34 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 19:30:33 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 7
X-Gerrit-Change-Id: I3e6043178935fdd05e6ea78c411dac5decb7ac64
X-Gerrit-Change-Number: 2153
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2153?usp=email>
X-Gerrit-Commit: 51239ebf6948bf16fb9cfef0d6e0ec41218d9c84
In-Reply-To: <gerrit.1794074511000.I3e6043178935fdd05e6ea78c411dac5decb7ac64@gerrit.openvpn.net>
References: <gerrit.1794074511000.I3e6043178935fdd05e6ea78c411dac5decb7ac64@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDc0NTExMDAwLkkzZTYwNDMxNzg5MzVmZGQwNWU2ZWE3OGM0MTFkYWM1ZGVjYjdhYzY0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3f342371b5d95fabefa4165067e0addba3fc04ca-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXkbh-000000006Vo-0rxn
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6138195955635058310=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6138195955635058310==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="imsLobk0epk="; charset=UTF-8

--imsLobk0epk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#7) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2153?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Gert Doering


Change subject: networking_freebsd: fix r=
oute command and return value details
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

networking_freebsd: fix route command and return =
value details

- Return -1 on failure, as networking=2Eh documents, instead=
 of 1=2E
- Add the interface as scope to link-local IPv6 gateways=2E
- Use =
"delete" and "-inet6", as route=2Ec does=2E DragonFly's route(8)
  has no "=
del" or "-6"=2E

All current callers (DCO iroutes) ignore the return value=
=2E

Change-Id: I3e6043178935fdd05e6ea78c411dac5decb7ac64
Signed-off-by: Ra=
zvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2153
Me=
ssage-Id: <20261121174810=2E12250-1-gert@greenie=2Emuc=2Ede>
URL: https://w=
ww=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg41771=2E=
html
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvp=
n/networking_freebsd=2Ec
1 file changed, 22 insertions(+), 24 deletions(-)
=


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/53/215=
3/7

diff --git a/src/openvpn/networking_freebsd=2Ec b/src/openvpn/networki=
ng_freebsd=2Ec
index 8ba6326=2E=2Eabcc026 100644
--- a/src/openvpn/networki=
ng_freebsd=2Ec
+++ b/src/openvpn/networking_freebsd=2Ec
@@ -12,30 +12,26 @@=

 net_route_v4(const char *op, const in_addr_t *dst, int prefixlen, const i=
n_addr_t *gw,
              const char *iface, int table, int metric)
 {
- =
   char buf1[INET_ADDRSTRLEN], buf2[INET_ADDRSTRLEN];
-    in_addr_t _dst, =
_gw;
+    char buf[INET_ADDRSTRLEN];
+    in_addr_t _dst =3D ntohl(*dst);
 =
    struct argv argv =3D argv_new();
 
     ASSERT(gw || iface);
 
-    _ds=
t =3D ntohl(*dst);
-
     /* if we have a gateway (GW !=3D NULL) install ro=
ute to gateway IP
      * if not, install "connected" route to interface
  =
    * (needed to make 'ifconfig-push IPs outside server subnet' work)
     =
 */
+    argv_printf(&argv, "%s %s -net %s/%d", ROUTE_PATH, op,
+          =
      inet_ntop(AF_INET, &_dst, buf, sizeof(buf)), prefixlen);
     if (gw)=

     {
-        _gw =3D ntohl(*gw);
-        argv_printf(&argv, "%s %s -ne=
t %s/%d %s", ROUTE_PATH, op,
-                    inet_ntop(AF_INET, &_dst,=
 buf1, sizeof(buf1)), prefixlen,
-                    inet_ntop(AF_INET, &_=
gw, buf2, sizeof(buf2)));
+        in_addr_t _gw =3D ntohl(*gw);
+        a=
rgv_printf_cat(&argv, "%s", inet_ntop(AF_INET, &_gw, buf, sizeof(buf)));
  =
   }
     else
     {
-        argv_printf(&argv, "%s %s -net %s/%d -iface =
%s", ROUTE_PATH, op,
-                    inet_ntop(AF_INET, &_dst, buf1, s=
izeof(buf1)), prefixlen,
-                    iface);
+        argv_printf_=
cat(&argv, "-iface %s", iface);
     }
     /* without -fib, route(8) uses =
the FIB of the process */
     if (table >=3D 0)
@@ -48,14 +44,14 @@
 
    =
 argv_free(&argv);
 
-    return (!status);
+    return status ? 0 : -1;
 }=

 
 static int
 net_route_v6(const char *op, const struct in6_addr *dst, in=
t prefixlen, const struct in6_addr *gw,
              const char *iface, in=
t table, int metric)
 {
-    char buf1[INET6_ADDRSTRLEN], buf2[INET6_ADDRST=
RLEN];
+    char buf[INET6_ADDRSTRLEN];
     struct argv argv =3D argv_new(=
);
 
     ASSERT(gw || iface);
@@ -64,30 +60,32 @@
      * if not, install =
"connected" route to interface
      * (needed to make 'ifconfig-push IPs o=
utside server subnet' work)
      */
-    if (gw)
+    argv_printf(&argv, "=
%s %s -inet6 %s/%d", ROUTE_PATH, op,
+                inet_ntop(AF_INET6, d=
st, buf, sizeof(buf)), prefixlen);
+    if (gw && iface && IN6_IS_ADDR_LINK=
LOCAL(gw))
     {
-        argv_printf(&argv, "%s -6 %s -net %s/%d %s", ROU=
TE_PATH, op,
-                    inet_ntop(AF_INET6, dst, buf1, sizeof(buf=
1)), prefixlen,
-                    inet_ntop(AF_INET6, gw, buf2, sizeof(b=
uf2)));
+        /* a link-local gateway needs the interface as scope */
+ =
       argv_printf_cat(&argv, "%s%%%s", inet_ntop(AF_INET6, gw, buf, sizeof=
(buf)), iface);
+    }
+    else if (gw)
+    {
+        argv_printf_cat(&a=
rgv, "%s", inet_ntop(AF_INET6, gw, buf, sizeof(buf)));
     }
     else
   =
  {
-        argv_printf(&argv, "%s -6 %s -net %s/%d -iface %s", ROUTE_PATH=
, op,
-                    inet_ntop(AF_INET6, dst, buf1, sizeof(buf1)), pr=
efixlen,
-                    iface);
+        argv_printf_cat(&argv, "-ifa=
ce %s", iface);
     }
     if (table >=3D 0)
     {
         argv_printf_c=
at(&argv, "-fib %d", table);
     }
 
-
     argv_msg(M_INFO, &argv);
     =
bool status =3D openvpn_execve_check(&argv, NULL, 0, "ERROR: FreeBSD route =
command failed");
 
     argv_free(&argv);
 
-    return (!status);
+    re=
turn status ? 0 : -1;
 }
 
 int
@@ -108,14 +106,14 @@
 net_route_v4_del(con=
st openvpn_net_ctx_t *ctx, const in_addr_t *dst, int prefixlen, const in_ad=
dr_t *gw,
                  const char *iface, int table, int metric)
 {
- =
   return net_route_v4("del", dst, prefixlen, gw, iface, table, metric);
+ =
   return net_route_v4("delete", dst, prefixlen, gw, iface, table, metric);=

 }
 
 int
 net_route_v6_del(const openvpn_net_ctx_t *ctx, const struct in6=
_addr *dst, int prefixlen,
                  const struct in6_addr *gw, con=
st char *iface, int table, int metric)
 {
-    return net_route_v6("del", d=
st, prefixlen, gw, iface, table, metric);
+    return net_route_v6("delete"=
, dst, prefixlen, gw, iface, table, metric);
 }
 
 #endif /* if defined(TAR=
GET_FREEBSD) */

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2153?usp=3Demail
To unsubscribe, or for help writing mail filters, visi=
t https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: =
newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id:=
 I3e6043178935fdd05e6ea78c411dac5decb7ac64
Gerrit-Change-Number: 2153
Gerri=
t-PatchSet: 7
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Ge=
rrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: G=
ert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-dev=
el@lists=2Esourceforge=2Enet>

--imsLobk0epk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #7</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2153?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Gert Doering</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">net=
working_freebsd: fix route command and return value details<br><br>- Return=
 -1 on failure, as networking=2Eh documents, instead of 1=2E<br>- Add the i=
nterface as scope to link-local IPv6 gateways=2E<br>- Use &quot;delete&quot=
; and &quot;-inet6&quot;, as route=2Ec does=2E DragonFly&#39;s route(8)<br>=
  has no &quot;del&quot; or &quot;-6&quot;=2E<br><br>All current callers (D=
CO iroutes) ignore the return value=2E<br><br>Change-Id: I3e6043178935fdd05=
e6ea78c411dac5decb7ac64<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailb=
ox=2Eorg&gt;<br>Acked-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>G=
errit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2153<br>Message-Id: &=
lt;20261121174810=2E12250-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg41771=2Eht=
ml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br=
>M src/openvpn/networking_freebsd=2Ec<br>1 file changed, 22 insertions(+), =
24 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: mo=
nospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=
=2Enet:29418/openvpn refs/changes/53/2153/7</pre><pre style=3D"font-family:=
 monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvp=
n/networking_freebsd=2Ec b/src/openvpn/networking_freebsd=2Ec</span><br><sp=
an>index 8ba6326=2E=2Eabcc026 100644</span><br><span>--- a/src/openvpn/netw=
orking_freebsd=2Ec</span><br><span>+++ b/src/openvpn/networking_freebsd=2Ec=
</span><br><span>@@ -12,30 +12,26 @@</span><br><span> net_route_v4(const ch=
ar *op, const in_addr_t *dst, int prefixlen, const in_addr_t *gw,</span><br=
><span>              const char *iface, int table, int metric)</span><br><s=
pan> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    char buf1[I=
NET_ADDRSTRLEN], buf2[INET_ADDRSTRLEN];</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-    in_addr_t _dst, _gw;</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    char buf[INET_ADDRSTRLEN];</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+    in_addr_t _dst =3D ntohl(*dst);</span=
><br><span>     struct argv argv =3D argv_new();</span><br><span> </span><b=
r><span>     ASSERT(gw || iface);</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    _dst =3D ntohl(*dst);</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     /* if we have a g=
ateway (GW !=3D NULL) install route to gateway IP</span><br><span>      * i=
f not, install &quot;connected&quot; route to interface</span><br><span>   =
   * (needed to make &#39;ifconfig-push IPs outside server subnet&#39; work=
)</span><br><span>      */</span><br><span style=3D"color: hsl(120, 100%, 4=
0%);">+    argv_printf(&amp;argv, &quot;%s %s -net %s/%d&quot;, ROUTE_PATH,=
 op,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+               =
 inet_ntop(AF_INET, &amp;_dst, buf, sizeof(buf)), prefixlen);</span><br><sp=
an>     if (gw)</span><br><span>     {</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-        _gw =3D ntohl(*gw);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-        argv_printf(&amp;argv, &quot;%s %s -net %s/%=
d %s&quot;, ROUTE_PATH, op,</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-                    inet_ntop(AF_INET, &amp;_dst, buf1, sizeof(buf1))=
, prefixlen,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
           inet_ntop(AF_INET, &amp;_gw, buf2, sizeof(buf2)));</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        in_addr_t _gw =3D ntohl(*=
gw);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        argv_pr=
intf_cat(&amp;argv, &quot;%s&quot;, inet_ntop(AF_INET, &amp;_gw, buf, sizeo=
f(buf)));</span><br><span>     }</span><br><span>     else</span><br><span>=
     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        argv_pr=
intf(&amp;argv, &quot;%s %s -net %s/%d -iface %s&quot;, ROUTE_PATH, op,</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-                    inet_=
ntop(AF_INET, &amp;_dst, buf1, sizeof(buf1)), prefixlen,</span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-                    iface);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        argv_printf_cat(&amp;arg=
v, &quot;-iface %s&quot;, iface);</span><br><span>     }</span><br><span>  =
   /* without -fib, route(8) uses the FIB of the process */</span><br><span=
>     if (table &gt;=3D 0)</span><br><span>@@ -48,14 +44,14 @@</span><br><s=
pan> </span><br><span>     argv_free(&amp;argv);</span><br><span> </span><b=
r><span style=3D"color: hsl(0, 100%, 40%);">-    return (!status);</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+    return status ? 0 : -1;<=
/span><br><span> }</span><br><span> </span><br><span> static int</span><br>=
<span> net_route_v6(const char *op, const struct in6_addr *dst, int prefixl=
en, const struct in6_addr *gw,</span><br><span>              const char *if=
ace, int table, int metric)</span><br><span> {</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-    char buf1[INET6_ADDRSTRLEN], buf2[INET6_ADDRST=
RLEN];</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    char buf[=
INET6_ADDRSTRLEN];</span><br><span>     struct argv argv =3D argv_new();</s=
pan><br><span> </span><br><span>     ASSERT(gw || iface);</span><br><span>@=
@ -64,30 +60,32 @@</span><br><span>      * if not, install &quot;connected&=
quot; route to interface</span><br><span>      * (needed to make &#39;ifcon=
fig-push IPs outside server subnet&#39; work)</span><br><span>      */</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (gw)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    argv_printf(&amp;argv, &quot;%=
s %s -inet6 %s/%d&quot;, ROUTE_PATH, op,</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+                inet_ntop(AF_INET6, dst, buf, sizeof(b=
uf)), prefixlen);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  =
  if (gw &amp;&amp; iface &amp;&amp; IN6_IS_ADDR_LINKLOCAL(gw))</span><br><=
span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        ar=
gv_printf(&amp;argv, &quot;%s -6 %s -net %s/%d %s&quot;, ROUTE_PATH, op,</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-                    inet=
_ntop(AF_INET6, dst, buf1, sizeof(buf1)), prefixlen,</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                    inet_ntop(AF_INET6, gw,=
 buf2, sizeof(buf2)));</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        /* a link-local gateway needs the interface as scope */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        argv_printf_cat(&amp=
;argv, &quot;%s%%%s&quot;, inet_ntop(AF_INET6, gw, buf, sizeof(buf)), iface=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    else if (gw)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        argv_printf_cat(&amp;argv, &quot;%s&quot=
;, inet_ntop(AF_INET6, gw, buf, sizeof(buf)));</span><br><span>     }</span=
><br><span>     else</span><br><span>     {</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        argv_printf(&amp;argv, &quot;%s -6 %s -net %s=
/%d -iface %s&quot;, ROUTE_PATH, op,</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-                    inet_ntop(AF_INET6, dst, buf1, sizeof(bu=
f1)), prefixlen,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
               iface);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        argv_printf_cat(&amp;argv, &quot;-iface %s&quot;, iface);</span>=
<br><span>     }</span><br><span>     if (table &gt;=3D 0)</span><br><span>=
     {</span><br><span>         argv_printf_cat(&amp;argv, &quot;-fib %d&qu=
ot;, table);</span><br><span>     }</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span>     argv_msg(M_INFO, &amp=
;argv);</span><br><span>     bool status =3D openvpn_execve_check(&amp;argv=
, NULL, 0, &quot;ERROR: FreeBSD route command failed&quot;);</span><br><spa=
n> </span><br><span>     argv_free(&amp;argv);</span><br><span> </span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-    return (!status);</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+    return status ? 0 : -1;</s=
pan><br><span> }</span><br><span> </span><br><span> int</span><br><span>@@ =
-108,14 +106,14 @@</span><br><span> net_route_v4_del(const openvpn_net_ctx_=
t *ctx, const in_addr_t *dst, int prefixlen, const in_addr_t *gw,</span><br=
><span>                  const char *iface, int table, int metric)</span><b=
r><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    return =
net_route_v4(&quot;del&quot;, dst, prefixlen, gw, iface, table, metric);</s=
pan><br><span style=3D"color: hsl(120, 100%, 40%);">+    return net_route_v=
4(&quot;delete&quot;, dst, prefixlen, gw, iface, table, metric);</span><br>=
<span> }</span><br><span> </span><br><span> int</span><br><span> net_route_=
v6_del(const openvpn_net_ctx_t *ctx, const struct in6_addr *dst, int prefix=
len,</span><br><span>                  const struct in6_addr *gw, const cha=
r *iface, int table, int metric)</span><br><span> {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    return net_route_v6(&quot;del&quot;, ds=
t, prefixlen, gw, iface, table, metric);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+    return net_route_v6(&quot;delete&quot;, dst, prefi=
xlen, gw, iface, table, metric);</span><br><span> }</span><br><span> </span=
><br><span> #endif /* if defined(TARGET_FREEBSD) */</span><br></pre><p>To v=
iew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2153?usp=
=3Demail">change 2153</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2153?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: I3e6043178935fdd05e6ea78c411dac5decb7ac64 </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2153 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 7 </div>
<div style=3D"display:none"> Gerrit-=
Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
=

</body></html>
--imsLobk0epk=--


--===============6138195955635058310==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6138195955635058310==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6138195955635058310==--

