Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08479606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=D7yoZ4bA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CkgT0kvE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bcSmpxp8;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JKUvwlMC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bmTCPrvUMCUxAFcMW7jZ0YDXw0B+u2u+ilakc8cIwUw=; b=D7yoZ4bAAl76VAsxeNmd6xd7y6
	WRsPrv/Y6mqVzse1X730AvcgjHAxdj9jfrvKm1sK6IH40r+qPc3xpYpTVOf9KY8R2B4ebvl11PNXf
	/HBC2E5IBCoQk9RW56W3sLNMKiL+ZdeZJsnZCIdccE7tHau5QWRqFh1b2qbSv5jZZOJw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xasp0-000000004pP-372D;
	Tue, 08 Dec 2026 10:53:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xasoz-000000004pE-3Nfn
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:53:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=N7ifp3DGwuFwbm8UFGNHeb0dW8GwLvV4NcqmTNC+AIk=; b=CkgT0kvEjPhK20cjXRGeOkROMX
 tSbM/JjV6xARVbHD4M+E4u0UEKvVJQEWPhVyXclw2GeiEKu4A7sHkRNDfN+2vfPq9Esnfnik1UDDv
 hoAZi6H6BPDGqfAWZO1l6p1ygkBWwET0sx8kLHfRVcBC03ilvDHO4oimFnNBkxMEZ6tk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=N7ifp3DGwuFwbm8UFGNHeb0dW8GwLvV4NcqmTNC+AIk=; b=bcSmpxp8axsTWSMBofbrY6yIwA
 mVapOk4b7g5HWowX2BEUZxj9K7beRADuHm9qO6fvu/lwsGmTvztLXgPrzcYZ5wW5aczVZ/htwnZjT
 UEsoscGmL1HdBH2cGXyyv2DxZlvvYF6e750JKCeNUm9qLliiLSOivA90HJdcyNy9NF98=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xasow-000000000Bi-46yb for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 10:53:21 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so3421027f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 02:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796727192; x=1797331992; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=N7ifp3DGwuFwbm8UFGNHeb0dW8GwLvV4NcqmTNC+AIk=;
 b=JKUvwlMClEQ/uI5/KB3kWv8QG8pJacI+m/9Ak/PVDLUvFIWB2MXfTrZfzvWEHj2kPl
 +h35qXH3CYF4M7fGKEbmedJ8iCMbWvixK1Gcun0U4oy9oLA2/p5Z5TnMHPzcbWoC7ka6
 +/W3S3iXETXGcrXtlNvqFsx1CEf6rPy4VKwU6MBlCiS30hI2FeaT3SDtRhsow8dw1K2k
 R9Mie3gTGLdq26PTtL2MamaUMoIZpLjHv1AxjA26Ki1aPD+fnv1C+rqBViaZBbnbuycY
 HTVDilwnx3UiVMkPs7J7nHV0MKp9uSl7cEVep5RrEBQpa1iPkuKoJOTDNStJdO+LNeS3
 JQzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796727192; x=1797331992;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=N7ifp3DGwuFwbm8UFGNHeb0dW8GwLvV4NcqmTNC+AIk=;
 b=U+S6AWXXmKn908vHZJlnxPv6Ag/iaAbHFr2Umuw/kZ82zlfdj7fM5hGshCzN9DTbrR
 57shnJfoNhhbIDlf3pk5exaBLHUfmwCsKugGS6zchjCJYNA2uCzWnfi7p4gORYN7bcVT
 U+4T7MQDng++7UCYZHR+HRfZ8zjOJ46+M9/lQgGuHlyQBDhbB19017bw6iHKzkI0ZYvX
 P7FH4cvbiiTSvNXSKEz1AmE4vGlxOU3kKCvr/LvlbzsiwnTKlrU2uFlf/xPuZ0V+9T0J
 3NyZPvnBjFpTNJ09oSNRleqblTA6/HvoNLYgkl6Lyaftwugvz/650Rh7WlJ1uACB8QwJ
 nOwA==
X-Forwarded-Encrypted: i=1;
 AL+hErH0a+1b/e7GAovWOxaSX6o3ichjTzoJ9ne2lKS2kKpT19UiHnMFHEYy8bNOsCupo2KNwLmit6atbMPIuIg+@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+Nbanm/+LdwwjI6z71V2UkMfavcQ1s7+nmsgWmnOUg7cXsYw9F
 IB1WSHsYRMfz1SYJc3hcVMmsKUaE5duyopQXJvWTNGVPdydY6BxaF1KsqKKBsduMl0rDQUpWCKo
 ydp1lu8wgkBEfOYH7hC2YICyRzE0ZOILtiShsRUV+pV8BxeP/ljTGvR88ej3Zerwc/wgio9ZZ2u
 scVxtsjQ==
X-Gm-Gg: AZFdTZeOHLaIHYhge7eUYdCcwxvXmbB9nZ0v3jfLCXml11mqcya8PUCa2PAqmpRC4wD
 ky/iv/8RXcXF3N5J4i/c+5N/tbos5EWpOBBBS6Dt637mZhaAgbSwd+R5CXTcBDJtjqrRmdOFNqZ
 Jh9JNLqZalcStQCPiXqWCB8qSgrPMHPZuKAgvKKgR9KX1A0D6l4SgPXwrh+JIHu/Tt+w1ohPKDO
 2z4z/e/hDSHBrm2pKXqivkCr+LfuVS9d0ytn8dTaMSYya2id5tGK+Uqhy6TasGmMeNtRZ4K41SA
 Nlv5xzNKPFzH0ua0OeKProkD1lji9n3EO7eJwISvyU0nfFV0qjHrZdPoP45cpXPpc67KLClU2Qf
 Ql9CU0fbi+yuwGeu8Ql2k/CfRIT2WF9ene+wPS5mze3ZqqkcF3vZMSLzAZhzBYQujRLn2RuX61I
 1H0LackZLDchTWUGXBrrPkSeHc1TKIAF+RDkhr/VGDGjJGaYSNzRXjo0iHyv8sW3kLtqZF0WUZa
 0G/X3kDj2H+2R8ZO22mc7QishJkup7YvlMrfkIYx/JdfbFbXREN8Awm+fTUwikaduj37/sFk1/r
 6PcAX9tkg06MxbiV2arjW4AbQH2K8P6VGGRbaEqujxNPcwPF2uikLCn3gARehxGfoAjODyZ5UNM
 pzE+n9BFg9zM6kjZ3NegyGcuHZuGLqvndY/Hl5WZNyr5FIvSdGeWoW2DUO+rte0QDc5aBfZjvFG
 DHvtLzDnVU6B2gaw==
X-Received: by 2002:a05:600c:310f:b0:4bb:aa4f:c022 with SMTP id
 5b1f17b1804b1-4bbeb6caa00mr284551815e9.2.1796727192198; 
 Tue, 08 Dec 2026 02:53:12 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e0b0c8csm30495859f8f.2.2026.12.08.02.53.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 02:53:11 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 10:53:11 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I494fb8f3c95d2654fc6237631e1b1258b20a0936
X-Gerrit-Change-Number: 2384
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2384?usp=email>
X-Gerrit-Commit: 1a8be7ed701897b9800893b6515a7b4e0d15d387
In-Reply-To: <gerrit.1796074236000.I494fb8f3c95d2654fc6237631e1b1258b20a0936@gerrit.openvpn.net>
References: <gerrit.1796074236000.I494fb8f3c95d2654fc6237631e1b1258b20a0936@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDc0MjM2MDAwLkk0OTRmYjhmM2M5NWQyNjU0ZmM2MjM3NjMxZTFiMTI1OGIyMGEwOTM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f1cc975f69acfaed230c53ace2df0d01063f2155-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xasow-000000000Bi-46yb
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: crypto.h: fix
 doxygen warnings for struct key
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
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8049911686293412113=="
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8049911686293412113==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="j7054SG16UY="; charset=UTF-8

--j7054SG16UY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2384?usp=3Demail )

Change subject: crypto=2Eh: fix doxygen war=
nings for struct key
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E

crypto=2Eh: fix doxygen warnings for struct key

The note about the=
 wire format was appended to the @ingroup line, so
doxygen took each of its=
 words for a group name and warned about it=2E
Move the note into its own p=
aragraph=2E

Change-Id: I494fb8f3c95d2654fc6237631e1b1258b20a0936
Signed-of=
f-by: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Acked-by: Razvan Cojocaru <=
razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2384
Message-Id: <20261207212800=2E20858-1-gert@greenie=2Emuc=2Ede>
URL:=
 https://lore=2Ekernel=2Eorg/openvpn-devel/20261207212800=2E20858-1-gert@gr=
eenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
=
M src/openvpn/crypto=2Eh
1 file changed, 4 insertions(+), 2 deletions(-)


=


diff --git a/src/openvpn/crypto=2Eh b/src/openvpn/crypto=2Eh
index f0cacd=
e=2E=2E300e9b7 100644
--- a/src/openvpn/crypto=2Eh
+++ b/src/openvpn/crypto=
=2Eh
@@ -138,8 +138,10 @@
 
 /**
  * Container for unidirectional cipher an=
d HMAC %key material=2E
- * @ingroup control_processor=2E This is used as a=
 wire format/file format
- * key, so it cannot be changed to add fields or =
change the length of fields
+ * @ingroup control_processor
+ *
+ * This is =
used as a wire format/file format key, so it cannot be changed
+ * to add f=
ields or change the length of fields=2E
  */
 struct key
 {

-- 
To view, v=
isit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2384?usp=3Demail
To unsubsc=
ribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Ene=
t/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
=
Gerrit-Branch: master
Gerrit-Change-Id: I494fb8f3c95d2654fc6237631e1b1258b2=
0a0936
Gerrit-Change-Number: 2384
Gerrit-PatchSet: 2
Gerrit-Owner: Heiko Hu=
nd <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2E=
org>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--j7054SG16UY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2384?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">crypto=2Eh: fix doxygen warnings f=
or struct key<br><br>The note about the wire format was appended to the @in=
group line, so<br>doxygen took each of its words for a group name and warne=
d about it=2E<br>Move the note into its own paragraph=2E<br><br>Change-Id: =
I494fb8f3c95d2654fc6237631e1b1258b20a0936<br>Signed-off-by: Heiko Hund &lt;=
heiko@ist=2Eeigentlich=2Enet&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@m=
ailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2384<br>Message-Id: &lt;20261207212800=2E20858-1-gert@greenie=2Emuc=2Ede&gt=
;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261207212800=2E20858-=
1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=
=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/crypto=2Eh<br>1 file changed, 4 ins=
ertions(+), 2 deletions(-)<br><br></pre>
<pre style=3D"font-family: monospa=
ce,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/crypto=
=2Eh b/src/openvpn/crypto=2Eh</span><br><span>index f0cacde=2E=2E300e9b7 10=
0644</span><br><span>--- a/src/openvpn/crypto=2Eh</span><br><span>+++ b/src=
/openvpn/crypto=2Eh</span><br><span>@@ -138,8 +138,10 @@</span><br><span> <=
/span><br><span> /**</span><br><span>  * Container for unidirectional ciphe=
r and HMAC %key material=2E</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">- * @ingroup control_processor=2E This is used as a wire format/file f=
ormat</span><br><span style=3D"color: hsl(0, 100%, 40%);">- * key, so it ca=
nnot be changed to add fields or change the length of fields</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+ * @ingroup control_processor</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+ *</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+ * This is used as a wire format/file for=
mat key, so it cannot be changed</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+ * to add fields or change the length of fields=2E</span><br><=
span>  */</span><br><span> struct key</span><br><span> {</span><br></pre><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2384?=
usp=3Demail">change 2384</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2384?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: merged </=
div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I494fb8f3c95d2654fc6237631e1b1258b20a0936 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2384 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojoca=
ru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

=
</body></html>
--j7054SG16UY=--


--===============8049911686293412113==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8049911686293412113==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8049911686293412113==--

