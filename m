Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C53606A332
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=l+2QTZGt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XWvQSfHv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZG/J30Ul;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=eIjNgO5Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G+FUEhn6rjO/rtKd3K5/Legqx9DJRZ7ChrudW+8rR+Y=; b=l+2QTZGtqmXr/44yi5k5qRD7I6
	0zw6PbL5yQ6+kDwIfp4Hnuqzudi0KZFx+8S4XObsB508MzikRmOMYoQP3X+oCuXZfLs/2C5cBfAQN
	paVqYgl40UezibVqBtDLrAD0agKjKJ6RScqo8DT8i69SM0XxErb2ncaQ+qbsmwrtlW0k=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY62F-000000004Rk-1Kum;
	Mon, 30 Nov 2026 18:23:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY62E-000000004Ra-0B6x
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:23:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Nm90tGmh1p+URYhjgwCyIDc26+y5ja+z7IsWUGL4Qis=; b=XWvQSfHvbEYkwti9hmi9hxkNRq
 rKxqWl3jqYTzb2IopeqjHbNudxjWpeF/Z5yIGb8i/9BsHMOzESkYSPVpUfTtEVrcszQ7t/8TwFqHF
 8+NW1XD94AYlEKqIsr0H14R+5UR22kRwQhrMW80c+byPE6T0zPMQji8paLgg/eQsxyTU=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Nm90tGmh1p+URYhjgwCyIDc26+y5ja+z7IsWUGL4Qis=; b=ZG/J30Ulhg/nOFu+4Nfqv1XACO
 XrS1qG0p27Z+TmQsR3Ek9F2LOa3BrhAFcxeRDqrLf+p4J54du73prhiYDCLn58iR2Na9t8jHUdoBL
 /JU+RUFf29vxVSAKITubdQ4Fgp9JV00OpusTH2xTru44mqMbG2VeiEaNRdeWExGhwGyw=;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY62C-000000007Ep-1LJ9 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:23:29 +0000
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso109008835e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 10:23:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796063002; x=1796667802; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Nm90tGmh1p+URYhjgwCyIDc26+y5ja+z7IsWUGL4Qis=;
 b=eIjNgO5Z212J0+wZJMBF1sK9SFAW/LAjTQJ4MXoWNC5oxBebWcPGsZfwOc+qyMWbaJ
 RdatYHKU7ppECx7dZ9MYllMEPQPD/QDcTOeqPd0rm8Eqlhm+aNemI2dG3mJIfDz5GWP/
 oQwi4Dc95npneoCvXtEnaOfF9rkKCx4FroCCohL+xqLwrFSw57N9VrIojcS9F9oM4z/1
 2vqKZneW0wqRkasJqSftQKeBvcKpz4QGuyp4kAFiI2mRhspFm9JsvlWfN8XGtWkKJB1U
 luxjD2e8V0tddXnoTX3DJTESTtGzXCWm85jxTPpii5QtJQ1cCbQ49pdgDjLNt5PvFDHu
 tS3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063002; x=1796667802;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Nm90tGmh1p+URYhjgwCyIDc26+y5ja+z7IsWUGL4Qis=;
 b=whNI80gX1J98Bdx76oo6ki1V8KyRM5wWL+j2WrnH5Fn9Itrdsy0Eu7UoMK0E7M8fUc
 YI7ckn77UiTdSkQA3Be2+vCSApwwLs2reJoSCz/tub6S+X5QuCEwBhfobnLq978RwwkE
 db3h4bWiZIa6A7Veftt50xyQneLJC1fH8QHtDGmhSmY/Fekb2QDLhqamDlKpDWu5qqKY
 7XFeSdVQ2RJxXahMZGBwJBEUqlz9hTAX7dfqm3XmNtkdbjgXeNBz8ripauSeVlexfoMy
 OyH2wn67oHP/umek61k8ggyavoqKXt+BaTUNlyp8pRvSF/2eDMODPmE2bFcQtbtRuhr6
 bZuw==
X-Gm-Message-State: APuU4Z9pCFQdWZeoay+iS71cQW1lqp1pbF8yM15ObrXtxszo1ir12JLY
 QDL98hbcQOCBXZf3JfMKLb5qAKjNWFw8Z8Nx5DcOqtgjWpL0rhA6hiFD04P6RzFGsQPBrEWaB7k
 PJazMJ46z7DKFgIx8wCJtbZQKkg+gbP3bxCDxvaLJhtSoWrrO55jRFiSg0AwxHixGInu1
X-Gm-Gg: AZFdTZce8Izy1GNROTOAcPkeyhIsLIYxCT8lhK8ecBZ4tRTkc7/qM5llx15znkR0I1T
 hm0igPkFkt8cRGZnrouIxtG349Pa2tIZg283H2adQxYNey+uV9UvrMm2Q1Wlaab96okGiyY4Xrx
 Gedxq20m8yRD/kYudaMFA/iXhe7US8guG3hyuipdSRRyKzhbGLvFoenuajGBHEv3j7wnphoF348
 mDhRMU5bjlvaxWHOgmeUhMLo8/hZP+GQQQ/I2OpZ+RQ5iEAnz+yBgfRbMjPLenQspfKEVkszedI
 aqDIP3CbUOh1QXpPybg9JcYadG+ghHyezu1foZvzp+sbm+l5YYwjx0DSmXKiZeguNrPwm/qxZnv
 TmcIsRNaxfHzZ9ogfd5F/a0TyW1jXDOE7rXOgyMeCLIpGzANyuEn9vzGAjOV+PgmHMcQtdcS342
 OLEN586txZQp0+B4sJp0yoXxko6PNp0gJcu+Jw0d7OiuOIjq7VHKqfRGtDo4PklHQmWU1HyPYaB
 uyhLI0MGCX/6r+qMpIN6M/yhNdIixyZn+WHpyJtGKXVUwc72PiMNxw6qjZiUPZv2zotz0lH9h1S
 0IR72Z8PPNL15aJ4XYpxBGCg9mlW8BVneP7Jc340LcGtg9U/bInUQoZk8EVS+Ec7c05xcWVt9p0
 uIJyB/7gUzriNZRGZQyQKmqoHcL+k+20/1me3jGIZcrimLI0bsMxiMX+WUTiDiQIm5/an/x1oSj
 ZZ8i9OCcvewutKibQ=
X-Received: by 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id
 5b1f17b1804b1-4bb888120famr702336065e9.16.1796063001396; 
 Mon, 30 Nov 2026 10:23:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb85399d52sm892511395e9.6.2026.11.30.10.23.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:23:21 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 18:23:20 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b
X-Gerrit-Change-Number: 2369
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2369?usp=email>
X-Gerrit-Commit: a1a1e5ded8087bceea399bc6be86b833be31da3f
In-Reply-To: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
References: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTY0MTk1MDAwLkk0NTliY2QwMTkzMzQ3Njk4YjI3NGIwZDc5YjhmMTg3Mjg5ZDQ1ODliQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8a2dd62010cfdbd1e8318021cc5ce991b6bae7de-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY62C-000000007Ep-1LJ9
Subject: [Openvpn-devel] [S] Change in openvpn[master]: mroute: remove
 leftovers of the PF removal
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2397703979863498974=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2397703979863498974==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="W80ziTGa0VU="; charset=UTF-8

--W80ziTGa0VU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2369?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Frank Lichtenheld


Change subject: mroute: remove lefto=
vers of the PF removal
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E

mroute: remove leftovers of the PF removal

Commit 1308ccec ("Re=
move support for PF (Packet Filter)") removed the
last users of the MROUTE_=
SEC_* flags, the code setting MR_ARP and all
callers passing MAPF_SHOW_ARP=
=2E Drop them and the "ARP/" branch in
mroute_addr_print_ex() that could no=
 longer be reached, and renumber
the remaining flags to close the gaps=2E

=
Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b
Signed-off-by: Razvan =
Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Frank Lichtenheld <frank@lichten=
held=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369
Mes=
sage-Id: <20261130152618=2E17524-1-gert@greenie=2Emuc=2Ede>
URL: https://ww=
w=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42227=2Eh=
tml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn=
/mroute=2Ec
M src/openvpn/mroute=2Eh
2 files changed, 3 insertions(+), 18 d=
eletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/ch=
anges/69/2369/3

diff --git a/src/openvpn/mroute=2Ec b/src/openvpn/mroute=
=2Ec
index 261d25a=2E=2Ef102071 100644
--- a/src/openvpn/mroute=2Ec
+++ b/s=
rc/openvpn/mroute=2Ec
@@ -392,10 +392,6 @@
 
             case MR_ADDR_IPV4=
:
             {
-                if ((flags & MAPF_SHOW_ARP) && (maddr=2Et=
ype & MR_ARP))
-                {
-                    buf_printf(&out, "AR=
P/");
-                }
                 if (maddr=2Etype & MR_WITH_PROTO)=

                 {
                     buf_printf(&out, "%s:", proto2asci=
i(maddr=2Eproto, AF_INET, false));
diff --git a/src/openvpn/mroute=2Eh b/sr=
c/openvpn/mroute=2Eh
index 9d61b22=2E=2Ebccfed5 100644
--- a/src/openvpn/mr=
oute=2Eh
+++ b/src/openvpn/mroute=2Eh
@@ -40,13 +40,6 @@
 #define MROUTE_EX=
TRACT_MCAST     (1 << 2)
 #define MROUTE_EXTRACT_IGMP      (1 << 3)
 
-#def=
ine MROUTE_SEC_EXTRACT_SUCCEEDED (1 << (0 + MROUTE_SEC_SHIFT))
-#define MRO=
UTE_SEC_EXTRACT_BCAST     (1 << (1 + MROUTE_SEC_SHIFT))
-#define MROUTE_SEC=
_EXTRACT_MCAST     (1 << (2 + MROUTE_SEC_SHIFT))
-#define MROUTE_SEC_EXTRAC=
T_IGMP      (1 << (3 + MROUTE_SEC_SHIFT))
-
-#define MROUTE_SEC_SHIFT 4
-
 =
/*
  * Choose the largest address possible with
  * any of our supported ty=
pes, which is IPv6
@@ -69,14 +62,11 @@
 /* Address type mask indicating tha=
t netbits is part of address */
 #define MR_WITH_NETBITS 8
 
-/* Indicates =
than IPv4 addr was extracted from ARP packet */
-#define MR_ARP 16
-
 /* Ad=
dress type mask indicating that proto # is part of address */
-#define MR_W=
ITH_PROTO 32
+#define MR_WITH_PROTO 16
 
 /* MRoute is an on link/scope add=
ress needed for DCO on Unix platforms */
-#define MR_ONLINK_DCO_ADDR 64
+#d=
efine MR_ONLINK_DCO_ADDR 32
 
 struct mroute_addr
 {
@@ -154,8 +144,7 @@
 
=
 #define MAPF_SUBNET            (1 << 0)
 #define MAPF_IA_EMPTY_IF_UNDEF (1=
 << 1)
-#define MAPF_SHOW_ARP          (1 << 2)
-#define MAPF_SHOW_FAMILY  =
     (1 << 3)
+#define MAPF_SHOW_FAMILY       (1 << 2)
 const char *mroute_=
addr_print_ex(const struct mroute_addr *ma, const unsigned int flags,
     =
                             struct gc_arena *gc);
 

-- 
To view, visit ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail
To unsubscribe, o=
r for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Ge=
rrit-Branch: master
Gerrit-Change-Id: I459bcd0193347698b274b0d79b8f187289d4=
589b
Gerrit-Change-Number: 2369
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zva=
n Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-open=
vpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2E=
com>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-C=
C: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--W80ziTGa0VU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2369?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Frank Lichtenheld</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">mroute: remove leftovers of the PF removal<br><br>Commit 1308ccec (&quo=
t;Remove support for PF (Packet Filter)&quot;) removed the<br>last users of=
 the MROUTE_SEC_* flags, the code setting MR_ARP and all<br>callers passing=
 MAPF_SHOW_ARP=2E Drop them and the &quot;ARP/&quot; branch in<br>mroute_ad=
dr_print_ex() that could no longer be reached, and renumber<br>the remainin=
g flags to close the gaps=2E<br><br>Change-Id: I459bcd0193347698b274b0d79b8=
f187289d4589b<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&g=
t;<br>Acked-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit=
 URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369<br>Message-Id: &lt;20=
261130152618=2E17524-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Ema=
il-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42227=2Ehtml<br=
>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M sr=
c/openvpn/mroute=2Ec<br>M src/openvpn/mroute=2Eh<br>2 files changed, 3 inse=
rtions(+), 18 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font=
-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/69/2369/3</pre><pre style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/=
src/openvpn/mroute=2Ec b/src/openvpn/mroute=2Ec</span><br><span>index 261d2=
5a=2E=2Ef102071 100644</span><br><span>--- a/src/openvpn/mroute=2Ec</span><=
br><span>+++ b/src/openvpn/mroute=2Ec</span><br><span>@@ -392,10 +392,6 @@<=
/span><br><span> </span><br><span>             case MR_ADDR_IPV4:</span><br=
><span>             {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                if ((flags &amp; MAPF_SHOW_ARP) &amp;&amp; (maddr=2Etype &a=
mp; MR_ARP))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
       {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             =
       buf_printf(&amp;out, &quot;ARP/&quot;);</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-                }</span><br><span>                =
 if (maddr=2Etype &amp; MR_WITH_PROTO)</span><br><span>                 {</=
span><br><span>                     buf_printf(&amp;out, &quot;%s:&quot;, p=
roto2ascii(maddr=2Eproto, AF_INET, false));</span><br><span>diff --git a/sr=
c/openvpn/mroute=2Eh b/src/openvpn/mroute=2Eh</span><br><span>index 9d61b22=
=2E=2Ebccfed5 100644</span><br><span>--- a/src/openvpn/mroute=2Eh</span><br=
><span>+++ b/src/openvpn/mroute=2Eh</span><br><span>@@ -40,13 +40,6 @@</spa=
n><br><span> #define MROUTE_EXTRACT_MCAST     (1 &lt;&lt; 2)</span><br><spa=
n> #define MROUTE_EXTRACT_IGMP      (1 &lt;&lt; 3)</span><br><span> </span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-#define MROUTE_SEC_EXTRACT_S=
UCCEEDED (1 &lt;&lt; (0 + MROUTE_SEC_SHIFT))</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-#define MROUTE_SEC_EXTRACT_BCAST     (1 &lt;&lt; (1 =
+ MROUTE_SEC_SHIFT))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#=
define MROUTE_SEC_EXTRACT_MCAST     (1 &lt;&lt; (2 + MROUTE_SEC_SHIFT))</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-#define MROUTE_SEC_EXTRAC=
T_IGMP      (1 &lt;&lt; (3 + MROUTE_SEC_SHIFT))</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-#define MROUTE_SEC_SHIFT 4</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-</span><br><span> /*</span><br><span>  * Choose the largest addre=
ss possible with</span><br><span>  * any of our supported types, which is I=
Pv6</span><br><span>@@ -69,14 +62,11 @@</span><br><span> /* Address type ma=
sk indicating that netbits is part of address */</span><br><span> #define M=
R_WITH_NETBITS 8</span><br><span> </span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-/* Indicates than IPv4 addr was extracted from ARP packet */</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define MR_ARP 16</span=
><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /* Addres=
s type mask indicating that proto # is part of address */</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-#define MR_WITH_PROTO 32</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+#define MR_WITH_PROTO 16</span><br=
><span> </span><br><span> /* MRoute is an on link/scope address needed for =
DCO on Unix platforms */</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-#define MR_ONLINK_DCO_ADDR 64</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+#define MR_ONLINK_DCO_ADDR 32</span><br><span> </span><br><spa=
n> struct mroute_addr</span><br><span> {</span><br><span>@@ -154,8 +144,7 @=
@</span><br><span> </span><br><span> #define MAPF_SUBNET            (1 &lt;=
&lt; 0)</span><br><span> #define MAPF_IA_EMPTY_IF_UNDEF (1 &lt;&lt; 1)</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-#define MAPF_SHOW_ARP     =
     (1 &lt;&lt; 2)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#d=
efine MAPF_SHOW_FAMILY       (1 &lt;&lt; 3)</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+#define MAPF_SHOW_FAMILY       (1 &lt;&lt; 2)</span=
><br><span> const char *mroute_addr_print_ex(const struct mroute_addr *ma, =
const unsigned int flags,</span><br><span>                                 =
 struct gc_arena *gc);</span><br></pre><p>To view, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail">change 2369</a>=2E To=
 unsubscribe, or for help writing mail filters, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscop=
e itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"=
action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail"/><meta=
 itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"dis=
play:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:no=
ne"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bra=
nch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I459bcd01=
93347698b274b0d79b8f187289d4589b </div>
<div style=3D"display:none"> Gerrit=
-Change-Number: 2369 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3=
 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt=
;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revie=
wer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=


</body></html>
--W80ziTGa0VU=--


--===============2397703979863498974==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2397703979863498974==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2397703979863498974==--

