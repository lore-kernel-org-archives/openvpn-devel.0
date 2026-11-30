Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D13BB606A320
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bxCISGSs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ipdu20l9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Ps+BZOnG;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DTpghJPf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a+CkGzazM33gGo4zTVtknuIwgURZ9hlm2SJ390dzSlE=; b=bxCISGSsYicymY8KPyk+BkdIib
	zi+9sXH3+3XFvqHo9UurmKI8lENpaGinlnIqjB6n3nOv+us9aOGcZ9LSbeV/bG1GV9Xc6EWKUMhB+
	oAThViEHMZ7RChtmWxTD0E0kflf7T7AJkn55NrUX84NP4pKU3nJxw/KR3GuIEq4C7LaM=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xY62G-000000001ZO-2I1f;
	Mon, 30 Nov 2026 18:23:32 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xY62E-000000001ZG-1bch
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:23:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8MouAgmMgPf1AerVgJ4kJWGqgJvj8uSund9FY/SiUME=; b=ipdu20l91d6RfKUI1UOsBrtSY6
 akZWZMModbXhBKBnd9oBlkAMfgxEw33o43JyvuzltIn2u88PbrN5fJIYkAQj5pJR/XM2PrLuatWOZ
 1CR5Kj+CTQw7Im9v94JZNRMxrRxoMmSs9G58vczWSNLZe7Oqg2g6NCBxNVBflrdTSS/A=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=8MouAgmMgPf1AerVgJ4kJWGqgJvj8uSund9FY/SiUME=; b=Ps+BZOnGxOsWqx1qlecogkdMef
 P+V9fw5/TLFeX2WCQWGRdNOGDLrtQW2MbGy5jOYmAgnqoJWbl8sOkc2MYboezZ6qsJfkRdJXO7Qtg
 oB35QDyVA8KqF+eZ1afs6hzMQqw4270uiYwT8fawkKIECvW/3wqejmB/EknkKM1qUM8E=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xY62C-000000004Da-3fIn for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 18:23:30 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo1215790f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 10:23:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796063002; x=1796667802; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8MouAgmMgPf1AerVgJ4kJWGqgJvj8uSund9FY/SiUME=;
 b=DTpghJPfsbyWzl5HQ67vzU/lX6QJyeNousqiAodBVm9vR+pHDtlAHDZg3qkZCAWS2w
 Mr0RQfDJTvCoIyY2drlSMwaeBg5Gskugb3Wz4cen74hPDvuotEp5wsUVw5YHoJiDZx5v
 DDZajv8pKqtHDvwWKR5q0jXoGl9v/yEJZWMVwVSpt3drh7RP0yCUVBlkf482sB1AKqOl
 yOvVlq5gct1IiyOA3Luf1CR8DHCFT40MDhMjejooKjy2gpXf9QamfMrXRvVsqIVA1Sz6
 CeHnIOSFKe8uRS3kMPPubKaXVSa7fWiba/TIiHfWFnnvIfL5XK0XdE6fKIDIw69oeBay
 eF4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063002; x=1796667802;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=8MouAgmMgPf1AerVgJ4kJWGqgJvj8uSund9FY/SiUME=;
 b=SpWUwjrAlSbarlcWBDyizyMqUp9rdjDIgoLV3yq+tP5HSxC0vgjKc4qt5e4O9EZpE+
 bLmtwIXRrnPtd2KdY0SLUvHJMziczZszA6fawaRQ4AZo3UHvdihkjMY1clDYe4eNLCGC
 f6pgT8d2G8qaWTal1RCn87CKSkSYxBU5n94hX4i7Nu6itZaUzTJmNwUBvaRVm3zD58va
 sBJWOlTX5lfLWsutL/YYK/0PO6b9GlnZax6kh5Jcija7d4+woFLlPpJfvT6w9gQTy/gY
 dNO8K/QmDwOw+F2NYDTtgQjc7NqAVtywkrrZVY7TBik1qIZcn7CnPhMQYd69HiPYRPYS
 aV6w==
X-Forwarded-Encrypted: i=1;
 AL+hErEl48uZOJS98d0fxXiGSNier00FtU/4b1U8xHmqa31OoJI8VxNlC9gyDUCsZjuLNnBkWy+traWdpDhR4DET@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8YYaqvVKGvoLm0cSlEJAwMR7/WwmittL1eLFjXDMcbzGSl2Kl+
 PsqXng8zWqnPMABS3ukT9/1fVAUbD/+EzIQMpYGLM3V1y2DZ5xmhRgyK6FYvncqJtDmThR+O5+t
 8ZtBKw7Vb4eiOKrjg3oFXbblvi8r4qLno5KyyfMPrQR3bWX4XaZCx0h3X3e8X4tp9kFT+
X-Gm-Gg: AZFdTZeYQy4pVG+DAGwEO8nK98SrpFPqgJ5wdQxcE/n8r72ui72twCdPLm810aOqBNN
 A93hawb0BTf+Ld7g7l4hu/KeEvjWfwCDe11G7wB9Bm0vKh3BNMCLd5sirP9CBjBP8cLbvenAR22
 QRljhevv2YZEPNJ3qfCMu89/h+GakZ4S3o3jzS1ExmDqCrgrLxIuLmEc2KIN8jN2KrkKewqB2Tn
 DnoraMdR4UQujzI0P8Lv9zc2/LjizR+O820Sl08nlnp8kqNdqiGIvhgEH8Cx7WLyqf3amvzhjMg
 /lRoYDDQhGPL13io6o/dXll6FVXUMcLQMRA1i/Nqni4mI0ptHKt1gtX0X8CqwWaEzHUwUHxi2BV
 Fw+NITI6xD5gIYad5hO73DMqfI43GKaxQrPKnjjDQMCsbhwk2vw6HjHvuKzt6LvCH0A/A4kBQ/+
 MiIXQDse+XUFtn4/nEiHiaMBTE0naa/lV4Vr5Zek0Y2eHoat2A9rHv7qAabJWQJQhAzes2KMKkP
 YVHl9zIi15ioEk+HagM+OBcKyoIS2x7E+k+yZyICuXb0HqPvju8+t3v0bTex93YUp2/1x63iKeu
 3fAVqCQ61LCThVq/eJM1cCoB+GEHVBbyd1jT2yWSR6EhhWaFow6lztsEkBQKxuYPK6WW3ZlmsLa
 Wv5cTQjy/CiIW86w70Wh0UdDl/yQUrjLptFmHBhdPJhERp3jYljnM94Eu3ccf2Y0E4GT4wwL1xu
 Bdv485s3Zi0L2J9Cs=
X-Received: by 2002:a05:6000:3113:b0:499:527f:ce55 with SMTP id
 ffacd0b85a97d-4aa5ab78750mr86580720f8f.27.1796063002121; 
 Mon, 30 Nov 2026 10:23:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b70c05b9desm41685822f8f.54.2026.11.30.10.23.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:23:21 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 18:23:21 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b
X-Gerrit-Change-Number: 2369
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2369?usp=email>
X-Gerrit-Commit: a1a1e5ded8087bceea399bc6be86b833be31da3f
In-Reply-To: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
References: <gerrit.1795964195000.I459bcd0193347698b274b0d79b8f187289d4589b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTY0MTk1MDAwLkk0NTliY2QwMTkzMzQ3Njk4YjI3NGIwZDc5YjhmMTg3Mjg5ZDQ1ODliQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8a2dd62010cfdbd1e8318021cc5ce991b6bae7de-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xY62C-000000004Da-3fIn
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4845686008981781147=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4845686008981781147==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="0VZCMA3pacQ="; charset=UTF-8

--0VZCMA3pacQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2369?usp=3Demail )

Change subject: mroute: remove leftovers of=
 the PF removal
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

mroute: remove leftovers of the PF removal

Commit 1308ccec ("Remove s=
upport for PF (Packet Filter)") removed the
last users of the MROUTE_SEC_* =
flags, the code setting MR_ARP and all
callers passing MAPF_SHOW_ARP=2E Dro=
p them and the "ARP/" branch in
mroute_addr_print_ex() that could no longer=
 be reached, and renumber
the remaining flags to close the gaps=2E

Change-=
Id: I459bcd0193347698b274b0d79b8f187289d4589b
Signed-off-by: Razvan Cojocar=
u <razvanc@mailbox=2Eorg>
Acked-by: Frank Lichtenheld <frank@lichtenheld=2E=
com>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369
Message-Id=
: <20261130152618=2E17524-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Emai=
l-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42227=2Ehtml
Sig=
ned-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/mroute=
=2Ec
M src/openvpn/mroute=2Eh
2 files changed, 3 insertions(+), 18 deletion=
s(-)




diff --git a/src/openvpn/mroute=2Ec b/src/openvpn/mroute=2Ec
index=
 261d25a=2E=2Ef102071 100644
--- a/src/openvpn/mroute=2Ec
+++ b/src/openvpn=
/mroute=2Ec
@@ -392,10 +392,6 @@
 
             case MR_ADDR_IPV4:
        =
     {
-                if ((flags & MAPF_SHOW_ARP) && (maddr=2Etype & MR_A=
RP))
-                {
-                    buf_printf(&out, "ARP/");
-   =
             }
                 if (maddr=2Etype & MR_WITH_PROTO)
         =
        {
                     buf_printf(&out, "%s:", proto2ascii(maddr=2E=
proto, AF_INET, false));
diff --git a/src/openvpn/mroute=2Eh b/src/openvpn/=
mroute=2Eh
index 9d61b22=2E=2Ebccfed5 100644
--- a/src/openvpn/mroute=2Eh
+=
++ b/src/openvpn/mroute=2Eh
@@ -40,13 +40,6 @@
 #define MROUTE_EXTRACT_MCAS=
T     (1 << 2)
 #define MROUTE_EXTRACT_IGMP      (1 << 3)
 
-#define MROUTE=
_SEC_EXTRACT_SUCCEEDED (1 << (0 + MROUTE_SEC_SHIFT))
-#define MROUTE_SEC_EX=
TRACT_BCAST     (1 << (1 + MROUTE_SEC_SHIFT))
-#define MROUTE_SEC_EXTRACT_M=
CAST     (1 << (2 + MROUTE_SEC_SHIFT))
-#define MROUTE_SEC_EXTRACT_IGMP    =
  (1 << (3 + MROUTE_SEC_SHIFT))
-
-#define MROUTE_SEC_SHIFT 4
-
 /*
  * Cho=
ose the largest address possible with
  * any of our supported types, which=
 is IPv6
@@ -69,14 +62,11 @@
 /* Address type mask indicating that netbits =
is part of address */
 #define MR_WITH_NETBITS 8
 
-/* Indicates than IPv4 =
addr was extracted from ARP packet */
-#define MR_ARP 16
-
 /* Address type=
 mask indicating that proto # is part of address */
-#define MR_WITH_PROTO =
32
+#define MR_WITH_PROTO 16
 
 /* MRoute is an on link/scope address neede=
d for DCO on Unix platforms */
-#define MR_ONLINK_DCO_ADDR 64
+#define MR_O=
NLINK_DCO_ADDR 32
 
 struct mroute_addr
 {
@@ -154,8 +144,7 @@
 
 #define M=
APF_SUBNET            (1 << 0)
 #define MAPF_IA_EMPTY_IF_UNDEF (1 << 1)
-#d=
efine MAPF_SHOW_ARP          (1 << 2)
-#define MAPF_SHOW_FAMILY       (1 <<=
 3)
+#define MAPF_SHOW_FAMILY       (1 << 2)
 const char *mroute_addr_print=
_ex(const struct mroute_addr *ma, const unsigned int flags,
               =
                   struct gc_arena *gc);
 

-- 
To view, visit https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail
To unsubscribe, or for help=
 writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3D=
email

Gerrit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: ma=
ster
Gerrit-Change-Id: I459bcd0193347698b274b0d79b8f187289d4589b
Gerrit-Cha=
nge-Number: 2369
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan Cojocaru <raz=
vanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eo=
rg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Rev=
iewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-deve=
l <openvpn-devel@lists=2Esourceforge=2Enet>

--0VZCMA3pacQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2369?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">mroute: remove leftovers of the PF=
 removal<br><br>Commit 1308ccec (&quot;Remove support for PF (Packet Filter=
)&quot;) removed the<br>last users of the MROUTE_SEC_* flags, the code sett=
ing MR_ARP and all<br>callers passing MAPF_SHOW_ARP=2E Drop them and the &q=
uot;ARP/&quot; branch in<br>mroute_addr_print_ex() that could no longer be =
reached, and renumber<br>the remaining flags to close the gaps=2E<br><br>Ch=
ange-Id: I459bcd0193347698b274b0d79b8f187289d4589b<br>Signed-off-by: Razvan=
 Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Frank Lichtenheld &lt;=
frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2369<br>Message-Id: &lt;20261130152618=2E17524-1-gert@greenie=2E=
muc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=
=2Esourceforge=2Enet/msg42227=2Ehtml<br>Signed-off-by: Gert Doering &lt;ger=
t@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/mroute=2Ec<br>M src/openvp=
n/mroute=2Eh<br>2 files changed, 3 insertions(+), 18 deletions(-)<br><br></=
pre>
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;=
"><span>diff --git a/src/openvpn/mroute=2Ec b/src/openvpn/mroute=2Ec</span>=
<br><span>index 261d25a=2E=2Ef102071 100644</span><br><span>--- a/src/openv=
pn/mroute=2Ec</span><br><span>+++ b/src/openvpn/mroute=2Ec</span><br><span>=
@@ -392,10 +392,6 @@</span><br><span> </span><br><span>             case MR=
_ADDR_IPV4:</span><br><span>             {</span><br><span style=3D"color: =
hsl(0, 100%, 40%);">-                if ((flags &amp; MAPF_SHOW_ARP) &amp;&=
amp; (maddr=2Etype &amp; MR_ARP))</span><br><span style=3D"color: hsl(0, 10=
0%, 40%);">-                {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                    buf_printf(&amp;out, &quot;ARP/&quot;);</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-                }</span><br><=
span>                 if (maddr=2Etype &amp; MR_WITH_PROTO)</span><br><span=
>                 {</span><br><span>                     buf_printf(&amp;ou=
t, &quot;%s:&quot;, proto2ascii(maddr=2Eproto, AF_INET, false));</span><br>=
<span>diff --git a/src/openvpn/mroute=2Eh b/src/openvpn/mroute=2Eh</span><b=
r><span>index 9d61b22=2E=2Ebccfed5 100644</span><br><span>--- a/src/openvpn=
/mroute=2Eh</span><br><span>+++ b/src/openvpn/mroute=2Eh</span><br><span>@@=
 -40,13 +40,6 @@</span><br><span> #define MROUTE_EXTRACT_MCAST     (1 &lt;&=
lt; 2)</span><br><span> #define MROUTE_EXTRACT_IGMP      (1 &lt;&lt; 3)</sp=
an><br><span> </span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define=
 MROUTE_SEC_EXTRACT_SUCCEEDED (1 &lt;&lt; (0 + MROUTE_SEC_SHIFT))</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-#define MROUTE_SEC_EXTRACT_BCAS=
T     (1 &lt;&lt; (1 + MROUTE_SEC_SHIFT))</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-#define MROUTE_SEC_EXTRACT_MCAST     (1 &lt;&lt; (2 + M=
ROUTE_SEC_SHIFT))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#def=
ine MROUTE_SEC_EXTRACT_IGMP      (1 &lt;&lt; (3 + MROUTE_SEC_SHIFT))</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-#define MROUTE_SEC_SHIFT 4</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span> /*</span><br><span>  * Ch=
oose the largest address possible with</span><br><span>  * any of our suppo=
rted types, which is IPv6</span><br><span>@@ -69,14 +62,11 @@</span><br><sp=
an> /* Address type mask indicating that netbits is part of address */</spa=
n><br><span> #define MR_WITH_NETBITS 8</span><br><span> </span><br><span st=
yle=3D"color: hsl(0, 100%, 40%);">-/* Indicates than IPv4 addr was extracte=
d from ARP packet */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#=
define MR_ARP 16</span><br><span style=3D"color: hsl(0, 100%, 40%);">-</spa=
n><br><span> /* Address type mask indicating that proto # is part of addres=
s */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define MR_WITH_P=
ROTO 32</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define MR_W=
ITH_PROTO 16</span><br><span> </span><br><span> /* MRoute is an on link/sco=
pe address needed for DCO on Unix platforms */</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-#define MR_ONLINK_DCO_ADDR 64</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+#define MR_ONLINK_DCO_ADDR 32</span><br>=
<span> </span><br><span> struct mroute_addr</span><br><span> {</span><br><s=
pan>@@ -154,8 +144,7 @@</span><br><span> </span><br><span> #define MAPF_SUB=
NET            (1 &lt;&lt; 0)</span><br><span> #define MAPF_IA_EMPTY_IF_UND=
EF (1 &lt;&lt; 1)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#def=
ine MAPF_SHOW_ARP          (1 &lt;&lt; 2)</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-#define MAPF_SHOW_FAMILY       (1 &lt;&lt; 3)</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+#define MAPF_SHOW_FAMILY     =
  (1 &lt;&lt; 2)</span><br><span> const char *mroute_addr_print_ex(const st=
ruct mroute_addr *ma, const unsigned int flags,</span><br><span>           =
                       struct gc_arena *gc);</span><br></pre><p>To view, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2369?usp=3Demail"=
>change 2369</a>=2E To unsubscribe, or for help writing mail filters, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</=
a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div =
itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><=
link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/23=
69?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></d=
iv>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div st=
yle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:=
none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Id: I459bcd0193347698b274b0d79b8f187289d4589b </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Number: 2369 </div>
<div style=3D"display:none"> G=
errit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83=
zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank=
@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>

</body></html>
--0VZCMA3pacQ=--


--===============4845686008981781147==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4845686008981781147==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4845686008981781147==--

