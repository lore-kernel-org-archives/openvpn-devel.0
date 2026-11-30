Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 227C4606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=V9ZUmTm5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=C1ewlU1n;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PK8CN9dm;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Qmy3Mia2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G8iQaJP9IQGWPJJVsiJ+XzLULO8WPd1KsdX3LMJ77y8=; b=V9ZUmTm5DDX7h9zH4bXV4Y4sOR
	CM6ZX7XPcLX5haL+rBvMdYaTzOEcpcnsmqC7B2oaimwc6pWfa7u329TjdgtYOO7/PNZgGZebrQ7/j
	eH04k+z36Z0xWzu0PrRyVMw0sqhSPtdwvJqPsVBYQc+leAyxS9e4eunhSFFdze6F6GFM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY1cI-000000006fU-0rm0;
	Mon, 30 Nov 2026 13:40:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY1cE-000000006fM-12SY
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:40:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=G7b82u88h+kkMuL0x03KIbGrPGBsDvKzsrLrZL7Zigs=; b=C1ewlU1ndekX6NNOUIOWuLXk8r
 0lMYZ4mMdldDaVo6XtReJeLs/mtod6CVPS4zSms3+OHz1Fh75o46ITFWLhWusKHnmrqcEn0QSAYmT
 duJKACglz8nY3eMhuq67xCQb9gYYuRvn8a6LpnyTRCjpM/npdnPyPGSoGeVLA5x+L7tE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=G7b82u88h+kkMuL0x03KIbGrPGBsDvKzsrLrZL7Zigs=; b=PK8CN9dmDqfrkPP1yKv8wxqYJw
 +2j+P6uI2IdDsSv0Nga7CJml8ZXrGHwDjoEfQ0mCWrsMARlwfjUIET4dqyfS3bmvbFd5JrVWJ/tZN
 DT6lqwG+zzrqtwidOl4qnuIWVX3noB8UKraNsf1KdCjoShxX3HHeSJkpnTzxtfWINFuo=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY1cA-000000006zX-0jON for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 13:40:22 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so82136755e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 05:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796046011; x=1796650811; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=G7b82u88h+kkMuL0x03KIbGrPGBsDvKzsrLrZL7Zigs=;
 b=Qmy3Mia24KvUtMIUJQtMPE+9hx6WEufX5S3DFaACL/vSrbF3Upno+kRRG4MIh/aVnU
 53yGzOdFBPdgz2TqJOjzsjz3JLqP4NFC2oaVWc0NLQJyJg0pxJ2ycyhvyJoVOM5mjY7v
 P3H6Ay5YgFwANhOvD41ESvTwaPx8FE4FtgvcZvqiPNzo+2LOwqLm/TrAXXRqah3SINqd
 KUWJMMwa79x6VLWyuracpQuwucWAmZUGcjEc+DGMn5c5Pc3WwY/o12fV0vDmy/Ght47J
 bR9CnuaeoE9skJJHGfKE9vDYkll0UBE3iGChp+f/K4LqDAyjQ1YvDmyro58GXXU0tOs+
 zKDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796046011; x=1796650811;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=G7b82u88h+kkMuL0x03KIbGrPGBsDvKzsrLrZL7Zigs=;
 b=EwDY7oF7SCOWGOsl+lHRPgNfoHI3fP2lynbMubn5/9znG0Y6w8Lz6Y1eF3DPb2aJSH
 ZKBwEhEXf4Kq6UtPTVFqvcoNI2/JsnPxJS7O55gkRh9/BWeptXhjEdo/sP9On+w2SSFD
 D2haF6fv0C5urUwific8bnvvg+oIblruFyoLHZoph3WLdrAjQJQGthvRNwuE3d3Ajuin
 oJ28Age/sBs6lW241TIRvT8GPKXFDc6dvHDY9qmBHz1xFy2lhZZMw4kTsFK6+xsEENfs
 AlOVqxc5NDDOxN+O9TNoRD/+HMxe5YJ/YjCe88z7BDtN572AaNHUXWDkDwUEMMPFwyQU
 D6pg==
X-Gm-Message-State: APuU4Z+ZoQ97DD6e9lGXqG3TzKvb0ImRQ9+hLFMLwDcbUxvD1PqTQZ5h
 /XhIMKKl37ASEIFe62rN4cxNsds+22rBt6sq4/r0WaRQRuKSIYmvzjkeJU2ReiL+VZG5v1JeUhF
 CLUeInnQQ/cbxV3KhBed9ituMJbmaNxh6oOcEbMMdQrFcEUfqCZZx2T4MJXdwfxYmCvecGw92zk
 A7wjFsAA==
X-Gm-Gg: AZFdTZc7oAFuhisgFMZQVt1iKxBedFk94g+xOZOUa5lLfypjo1IWouRIexsZzH46+pq
 P6WMz2OMFYGPoJ2efqMi/D42mUhEIn+9JK8peiOFPKHGImQFmfhO0Pit+Awe5tJQlGezKrsBS+T
 +b1TmaxRNB8gKSTO2vhVthNqs8jsDOLsXL1lHErD/i8nfhVIz0bEHkJyCCzT5HSZyKiXlUDyq10
 33z3LDV4ecophsB1VzKYAwHW2MpBwkhy+g0LPVrs4fb33dxgKEcVtAZmAP4irW3ioDg8sO3CFwS
 /lrGNBXEC6GN0i4JqO8M5diBYHixJ8o9NUOmCmzs6xB5X89MGJ9IsH+guOXwz7FJbRD2tlSImCA
 SybynUX4uLjy/PoexXPA6pVPGct3RV1T7l1dcEHPWoVqO3+JFAVp/0f0CbDz+y4N50tlPRyZ0Bh
 +D+IxGh/qyoP/fHwJUjCi/3ljGrwNMXUlQgn6JYScKOgyRImr6yeIS0Jw0/wkrsMGO6deR9edyt
 aKdGkRtSB3hEKXe3L/DS372IZX73YAMS+0jjUBQGOUqeeu3qryDPK6Ulvo82ycEBQW3euGPv4lg
 iZg40GkMDntSUoGRnEzS6xjM89QP4913J8VfXS6yX2HZbkOZ/z1omeBA8uapPNBvAJGRXKwmxnB
 ZleVGLyC1kClfQCnoiS7OonThdl66XCNVbtc81D9Hhc/KLjhT6F5jYBryyPmPgHxIozK5bTxaCZ
 Ddfi/FheTjC8qA81L5j4jZ9y8ubFqwYjhM8iMw
X-Received: by 2002:a05:600c:a088:b0:4bb:6473:cde9 with SMTP id
 5b1f17b1804b1-4bb8880f2d8mr588413475e9.6.1796046011212; 
 Mon, 30 Nov 2026 05:40:11 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8533579csm792744885e9.2.2026.11.30.05.40.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:40:10 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 13:40:08 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b
X-Gerrit-Change-Number: 2369
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2369?usp=email>
X-Gerrit-Commit: bae72170a757a58ca7e352a869732a2ff525a06a
In-Reply-To: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
References: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTY0MTk1MDAwLkk0NTliY2QwMTkzMzQ3Njk4YjI3NGIwZDc5YjhmMTg3Mjg5ZDQ1ODliQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <17c8e5bfcafa6891488ead2c0915d14972975da2-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY1cA-000000006zX-0jON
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
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6187884723184148953=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6187884723184148953==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="svpq6Tle+Mc="; charset=UTF-8

--svpq6Tle+Mc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Hello Arne Schwabe, Frank Lichtenheld, 

I'd like you =
to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2369?usp=3Demail

to look at the new patch set (#2)=2E

The foll=
owing approvals got outdated and were removed:
Code-Review-1 by Frank Licht=
enheld


Change subject: mroute: remove leftovers of the PF removal
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

mroute: remove left=
overs of the PF removal

Commit 1308ccec ("Remove support for PF (Packet Fi=
lter)") removed the
last users of the MROUTE_SEC_* flags, the code setting =
MR_ARP and all
callers passing MAPF_SHOW_ARP=2E Drop them and the "ARP/" br=
anch in
mroute_addr_print_ex() that could no longer be reached, and renumbe=
r
the remaining flags to close the gaps=2E

Change-Id: I459bcd0193347698b27=
4b0d79b8f187289d4589b
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg=
>
---
M src/openvpn/mroute=2Ec
M src/openvpn/mroute=2Eh
2 files changed, 3 =
insertions(+), 18 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29=
418/openvpn refs/changes/69/2369/2

diff --git a/src/openvpn/mroute=2Ec b/s=
rc/openvpn/mroute=2Ec
index 261d25a=2E=2Ef102071 100644
--- a/src/openvpn/m=
route=2Ec
+++ b/src/openvpn/mroute=2Ec
@@ -392,10 +392,6 @@
 
             =
case MR_ADDR_IPV4:
             {
-                if ((flags & MAPF_SHOW_A=
RP) && (maddr=2Etype & MR_ARP))
-                {
-                    buf=
_printf(&out, "ARP/");
-                }
                 if (maddr=2Etype=
 & MR_WITH_PROTO)
                 {
                     buf_printf(&out, =
"%s:", proto2ascii(maddr=2Eproto, AF_INET, false));
diff --git a/src/openvp=
n/mroute=2Eh b/src/openvpn/mroute=2Eh
index 9d61b22=2E=2Ebccfed5 100644
---=
 a/src/openvpn/mroute=2Eh
+++ b/src/openvpn/mroute=2Eh
@@ -40,13 +40,6 @@
 =
#define MROUTE_EXTRACT_MCAST     (1 << 2)
 #define MROUTE_EXTRACT_IGMP     =
 (1 << 3)
 
-#define MROUTE_SEC_EXTRACT_SUCCEEDED (1 << (0 + MROUTE_SEC_SHI=
FT))
-#define MROUTE_SEC_EXTRACT_BCAST     (1 << (1 + MROUTE_SEC_SHIFT))
-#=
define MROUTE_SEC_EXTRACT_MCAST     (1 << (2 + MROUTE_SEC_SHIFT))
-#define =
MROUTE_SEC_EXTRACT_IGMP      (1 << (3 + MROUTE_SEC_SHIFT))
-
-#define MROUT=
E_SEC_SHIFT 4
-
 /*
  * Choose the largest address possible with
  * any of=
 our supported types, which is IPv6
@@ -69,14 +62,11 @@
 /* Address type ma=
sk indicating that netbits is part of address */
 #define MR_WITH_NETBITS 8=

 
-/* Indicates than IPv4 addr was extracted from ARP packet */
-#define M=
R_ARP 16
-
 /* Address type mask indicating that proto # is part of address=
 */
-#define MR_WITH_PROTO 32
+#define MR_WITH_PROTO 16
 
 /* MRoute is an =
on link/scope address needed for DCO on Unix platforms */
-#define MR_ONLIN=
K_DCO_ADDR 64
+#define MR_ONLINK_DCO_ADDR 32
 
 struct mroute_addr
 {
@@ -1=
54,8 +144,7 @@
 
 #define MAPF_SUBNET            (1 << 0)
 #define MAPF_IA_=
EMPTY_IF_UNDEF (1 << 1)
-#define MAPF_SHOW_ARP          (1 << 2)
-#define M=
APF_SHOW_FAMILY       (1 << 3)
+#define MAPF_SHOW_FAMILY       (1 << 2)
 co=
nst char *mroute_addr_print_ex(const struct mroute_addr *ma, const unsigned=
 int flags,
                                  struct gc_arena *gc);
 

-- 
=
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail
=
To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eop=
envpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Pr=
oject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I459bcd0193347698b27=
4b0d79b8f187289d4589b
Gerrit-Change-Number: 2369
Gerrit-PatchSet: 2
Gerrit-=
Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <fra=
nk@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourc=
eforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg=
>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attent=
ion: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--svpq6Tle+Mc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>R=C4=83zvan Cojocaru <strong>uploaded patch set #2</strong> to =
this change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2369?usp=3Demail">View Change</a></p><p>The following approvals got outdate=
d and were removed:
Code-Review-1 by Frank Lichtenheld</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">mro=
ute: remove leftovers of the PF removal<br><br>Commit 1308ccec (&quot;Remov=
e support for PF (Packet Filter)&quot;) removed the<br>last users of the MR=
OUTE_SEC_* flags, the code setting MR_ARP and all<br>callers passing MAPF_S=
HOW_ARP=2E Drop them and the &quot;ARP/&quot; branch in<br>mroute_addr_prin=
t_ex() that could no longer be reached, and renumber<br>the remaining flags=
 to close the gaps=2E<br><br>Change-Id: I459bcd0193347698b274b0d79b8f187289=
d4589b<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>-=
--<br>M src/openvpn/mroute=2Ec<br>M src/openvpn/mroute=2Eh<br>2 files chang=
ed, 3 insertions(+), 18 deletions(-)<br><br></pre><pre class=3D"blocks" sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ss=
h://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/69/2369/2</pre><pre s=
tyle=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>dif=
f --git a/src/openvpn/mroute=2Ec b/src/openvpn/mroute=2Ec</span><br><span>i=
ndex 261d25a=2E=2Ef102071 100644</span><br><span>--- a/src/openvpn/mroute=
=2Ec</span><br><span>+++ b/src/openvpn/mroute=2Ec</span><br><span>@@ -392,1=
0 +392,6 @@</span><br><span> </span><br><span>             case MR_ADDR_IPV=
4:</span><br><span>             {</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-                if ((flags &amp; MAPF_SHOW_ARP) &amp;&amp; (mad=
dr=2Etype &amp; MR_ARP))</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-                {</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
                   buf_printf(&amp;out, &quot;ARP/&quot;);</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-                }</span><br><span>    =
             if (maddr=2Etype &amp; MR_WITH_PROTO)</span><br><span>        =
         {</span><br><span>                     buf_printf(&amp;out, &quot;=
%s:&quot;, proto2ascii(maddr=2Eproto, AF_INET, false));</span><br><span>dif=
f --git a/src/openvpn/mroute=2Eh b/src/openvpn/mroute=2Eh</span><br><span>i=
ndex 9d61b22=2E=2Ebccfed5 100644</span><br><span>--- a/src/openvpn/mroute=
=2Eh</span><br><span>+++ b/src/openvpn/mroute=2Eh</span><br><span>@@ -40,13=
 +40,6 @@</span><br><span> #define MROUTE_EXTRACT_MCAST     (1 &lt;&lt; 2)<=
/span><br><span> #define MROUTE_EXTRACT_IGMP      (1 &lt;&lt; 3)</span><br>=
<span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define MROUTE=
_SEC_EXTRACT_SUCCEEDED (1 &lt;&lt; (0 + MROUTE_SEC_SHIFT))</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-#define MROUTE_SEC_EXTRACT_BCAST     (=
1 &lt;&lt; (1 + MROUTE_SEC_SHIFT))</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-#define MROUTE_SEC_EXTRACT_MCAST     (1 &lt;&lt; (2 + MROUTE_S=
EC_SHIFT))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define MRO=
UTE_SEC_EXTRACT_IGMP      (1 &lt;&lt; (3 + MROUTE_SEC_SHIFT))</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-#define MROUTE_SEC_SHIFT 4</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-</span><br><span> /*</span><br><span>  * Choose the=
 largest address possible with</span><br><span>  * any of our supported typ=
es, which is IPv6</span><br><span>@@ -69,14 +62,11 @@</span><br><span> /* A=
ddress type mask indicating that netbits is part of address */</span><br><s=
pan> #define MR_WITH_NETBITS 8</span><br><span> </span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-/* Indicates than IPv4 addr was extracted from A=
RP packet */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define M=
R_ARP 16</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><s=
pan> /* Address type mask indicating that proto # is part of address */</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-#define MR_WITH_PROTO 32<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define MR_WITH_PROT=
O 16</span><br><span> </span><br><span> /* MRoute is an on link/scope addre=
ss needed for DCO on Unix platforms */</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-#define MR_ONLINK_DCO_ADDR 64</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+#define MR_ONLINK_DCO_ADDR 32</span><br><span> <=
/span><br><span> struct mroute_addr</span><br><span> {</span><br><span>@@ -=
154,8 +144,7 @@</span><br><span> </span><br><span> #define MAPF_SUBNET     =
       (1 &lt;&lt; 0)</span><br><span> #define MAPF_IA_EMPTY_IF_UNDEF (1 &l=
t;&lt; 1)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define MAPF=
_SHOW_ARP          (1 &lt;&lt; 2)</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-#define MAPF_SHOW_FAMILY       (1 &lt;&lt; 3)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#define MAPF_SHOW_FAMILY       (1 &lt=
;&lt; 2)</span><br><span> const char *mroute_addr_print_ex(const struct mro=
ute_addr *ma, const unsigned int flags,</span><br><span>                   =
               struct gc_arena *gc);</span><br></pre><p>To view, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail">change =
2369</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I459bcd0193347698b274b0d79b8f187289d4589b </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2369 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83z=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@=
lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvp=
n-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailb=
ox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>=


</body></html>
--svpq6Tle+Mc=--


--===============6187884723184148953==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6187884723184148953==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6187884723184148953==--

