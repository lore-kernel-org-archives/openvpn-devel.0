Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FF4606A31D
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IaUuYmww;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ivntlXz9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MBkB6yQG;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=TWqkQndB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v8klsRYl7yBkSELA/KankQE990oIys0NV7uJirsRZmU=; b=IaUuYmwwY5ZVm4tyjF4OOXrEyM
	3kIabrKacJn9LipfHVKOxTGprJjAA0PD4AeJKVO51elV6/sthL9iBILIOdIvbeIXAJ1VnMItQdIqX
	k9LrgpiyfRzUxyftmrMAm4XGuHl16hQexjfVi9n1POzSh42/e+8atjKa7XoYQgX/R9ak=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcmdo-000000004eK-0OdC;
	Sun, 13 Dec 2026 16:41:40 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xcmdl-000000004eD-433q
 for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:41:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gBWKSB6hjMqfcpKLYv/FJZMj/UzS5Eq11HRjWEfGQMc=; b=ivntlXz9YLX7Z+cYm3Z648XMOv
 FAsBWBn3/6FuYGr7NYvGkuuEG64Y2FWCb73PHo20zCgIwzUvbJspNXETY1ODnTBiU6W3nZCZuIiyy
 wADmCOdFo7wakUVrQDN/A9qDVCd+dufAv05WNgvA7bg4uviLsg2Y7XIGqWY6MWrnzP/g=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gBWKSB6hjMqfcpKLYv/FJZMj/UzS5Eq11HRjWEfGQMc=; b=MBkB6yQGHFLBvwOWHuaF/vhLwR
 acdP80XhafulmSpTxaHQNcCLlDhnwTl1TOISNTlEZHxioiSkHU6SJjaOfI/wswRrjsG0byy3L4HrM
 FPjUerLBqIrHJJWXzf+INCo4p5iVSZfSVcbz2cxhO336pLLnKeyrSArCj0sAWbieA4Vk=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcmdl-0000000080z-0Z1K for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:41:37 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso21801125e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 08:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797180090; x=1797784890; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=gBWKSB6hjMqfcpKLYv/FJZMj/UzS5Eq11HRjWEfGQMc=;
 b=TWqkQndBwOi+jWgOIkYtI4gqpPeUmNp8C09E/Fb4vDQ5ZZUHvNrUHBIgnCQ+9gbviG
 4/UNNE5yBeUF527F2p2TnilieijIlbMmdkH1gDDyV9Gm81f6PISgLoMFVaqjMq1Wlqst
 Ug/V3uGTObkHUuBoFnhD3unrBy5xIzvADCbxtr2/25I4Joh+kn42FOoxw7okBMeDu47d
 OrvZQdBNYkx9+Ne0pTXsucdagTU0rzARSfG23CNHyjSFpg7BipGg2BSlrlBgjeeJl0dS
 MscqOn0rmOkMo1/0GMQQ9/1IBH13fwTtALnqn80J1y3wwaAymRfLx+bftjRJDr1P3Uaj
 cPuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797180090; x=1797784890;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=gBWKSB6hjMqfcpKLYv/FJZMj/UzS5Eq11HRjWEfGQMc=;
 b=jzYnSyRJPhu5IbQfSpWdxfCAyB3eBr3AonJtenTcbFoxFU9gihWcsmEW19xVSeuTvq
 yKHZtUmSIeDOaWJ6IRyiHjnwwDbaFkBKaYcq1yhicFVpqlcY6i9DKMUw4KwJvf3Sap5/
 FXhwI6CLcfIrm/IqgluhUUjDyUK3juX1yuZc22Hed1yHx19TDJUht77zCFO82qRQkA60
 Q77/SoZ0eHJTgjdPRik4wWNQkz8Xnh33Cae5KTj42wGrTHs4zSwI7OnqvLAZhmjs9vBK
 bQ3/SOuJChbNc0e8EMDazEH9+VvGORePxbezVl5oPwihGF7dWHFTyXFWoI62PI2MMpGr
 jFKA==
X-Forwarded-Encrypted: i=1;
 AL+hErH3CKxTpDqIm/fdbNCoXBrnnEZkxZZCgBIQ/bFXXIrwn+hGpSSc01VeF/mqM5Kt4QKxFR20jWlscaePAIHh@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/oDSWQA49nQgQVcSbjH7FQIpRr+bzAhmdJwc4X0jlTy/JXsRCn
 sKo5GVsabyJgvQDRVZRRAXMRn0PzCWBRCMwlSeoXB/IEsxtoqL3cy3SX7Xk73o+18kL+BoAFCEH
 yEs3zOi4aCbD26FiTzyaieTeT55E483g3GQYrsoIMA1Cd0reJSmOSxD4Uaw3Cgisf0eKL
X-Gm-Gg: AZFdTZdXA687IZsJohFTcX3brT35IwDXufEegTAWIbgICu+ikkFdhYxvTFblYxDYDVu
 JI+5boJ0xeciBCEEc7lKLwetxmC5x6TBKETgjpuCbwu9xqSuQE6EEb23Liq9cx8BY2+jkqzvCZx
 U801oL89z64dZ8OdV9jbAtpPlXzzOYEFWZyAGJOR/bmmeGyf3nbj9MJJSq+hPCDqdUDboj6uut2
 egiEpWNhwYQIqPx6I0tKMMToiykugE8sLVlEPeRIsoiX/rW7tu3rX0LfCVj0a5PehyEHif657+j
 9TnirqlvbKDTpYKTzgbJPjblMtLxWnK/c4+FMRBFDhc8M9Z35bA9N0pfjz87wVCMleyko1hB3de
 cHQ+I4pbkUViFouvggk83C5nilq/BhQAVtYhCaXL65nkoUO+uaOpsmDqZkGiKYE+8ymSZ8sZSKZ
 59OHv2ULr/66jHIx+WZ7KaQgUkkkE+tbCpG1qtpUNTMtFnfwl15RA36Yh29Lm6yDkZRdAlRCT68
 fGuwqQdiaaUdzDMqCjvWA1wIXkTnV5qiSdwZ0bRr6iRnUyJv+xQOS2QzZwi2aLPKRQ61qYFltI9
 Ipc6w2XoUmVqnJU4Ap28fXNNCjQt7YiUQAfQ3B9GaFJa08Xv95W+tS3txvRbSN+YfGHuRs6nQLu
 KcSQfMD6SYSTZnyh2YweqKWuTjwdslOUBek8Ir9efO0/axWRClX3OHGlzIFc2vM3kCkWOa9HOGn
 7hXKWRAkxj00ApQZtJIf4lhbgIW+aUw0R976+sVkfJgiXMPkLsphsIyP5azQ==
X-Received: by 2002:a05:600c:34c8:b0:4bc:2bfe:978c with SMTP id
 5b1f17b1804b1-4bc34d87addmr75529705e9.26.1797180090373; 
 Sun, 13 Dec 2026 08:41:30 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28b1c383sm155217605e9.3.2026.12.13.08.41.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 08:41:30 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 13 Dec 2026 16:41:29 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I027a4a354b355f562849b20a893f3121946b9ad2
X-Gerrit-Change-Number: 2418
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2418?usp=email>
X-Gerrit-Commit: 44c05a23717ce6e9d2dc63c6de4f6cb52335806f
In-Reply-To: <gerrit.1796940890000.I027a4a354b355f562849b20a893f3121946b9ad2@gerrit.openvpn.net>
References: <gerrit.1796940890000.I027a4a354b355f562849b20a893f3121946b9ad2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkkwMjdhNGEzNTRiMzU1ZjU2Mjg0OWIyMGE4OTNmMzEyMTk0NmI5YWQyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1f1db5c818ad4f7cd801e35d8ac3b96853aabe89-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcmdl-0000000080z-0Z1K
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: mtu: Make BUF_SIZE
 a size_t to avoid conversion warnings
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
Content-Type: multipart/mixed; boundary="===============7753293379346428457=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7753293379346428457==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1F3YhIwb8Bo="; charset=UTF-8

--1F3YhIwb8Bo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2418?usp=3Demail )

Change subject: mtu: Make BUF_SIZE a size_t=
 to avoid conversion warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

mtu: Make BUF_SIZE a size_t to avoid conversion warnings

=
It is only used as argument to calls of alloc_buf(_gc)
so it should be size=
_t everywhere=2E In the case of
reliable_init this call was indirect, so ch=
ange the
buf_size param to be size_t as well=2E

Change-Id: I027a4a354b355f=
562849b20a893f3121946b9ad2
Signed-off-by: Frank Lichtenheld <frank@lichtenh=
eld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418
Message-Id: <20261211152600=
=2E20484-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/o=
penvpn-devel@lists=2Esourceforge=2Enet/msg42638=2Ehtml
Signed-off-by: Gert =
Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/mtu=2Eh
M src/openvpn/r=
eliable=2Ec
M src/openvpn/reliable=2Eh
3 files changed, 3 insertions(+), 3 =
deletions(-)




diff --git a/src/openvpn/mtu=2Eh b/src/openvpn/mtu=2Eh
ind=
ex 8f07e75=2E=2E5d98ffe 100644
--- a/src/openvpn/mtu=2Eh
+++ b/src/openvpn/=
mtu=2Eh
@@ -185,7 +185,7 @@
  * data=2E Also crypto needs an extra block fo=
r encryption=2E Therefore tailroom is
  * larger than the headroom=2E
  */
=
-#define BUF_SIZE(f) ((f)->buf=2Eheadroom + (f)->buf=2Epayload_size + (f)->=
buf=2Etailroom)
+#define BUF_SIZE(f) ((size_t)((f)->buf=2Eheadroom + (f)->b=
uf=2Epayload_size + (f)->buf=2Etailroom))
 
 /*
  * Function prototypes=2E
=
diff --git a/src/openvpn/reliable=2Ec b/src/openvpn/reliable=2Ec
index b045=
b1f=2E=2E21aed2f 100644
--- a/src/openvpn/reliable=2Ec
+++ b/src/openvpn/re=
liable=2Ec
@@ -317,7 +317,7 @@
 #endif
 
 void
-reliable_init(struct reliab=
le *rel, int buf_size, int offset, int array_size, bool hold)
+reliable_ini=
t(struct reliable *rel, size_t buf_size, int offset, int array_size, bool h=
old)
 {
     CLEAR(*rel);
     ASSERT(array_size > 0 && array_size <=3D REL=
IABLE_CAPACITY);
diff --git a/src/openvpn/reliable=2Eh b/src/openvpn/reliab=
le=2Eh
index 7b6fced=2E=2E7f05d3e 100644
--- a/src/openvpn/reliable=2Eh
+++=
 b/src/openvpn/reliable=2Eh
@@ -262,7 +262,7 @@
  *     structure can store=
 simultaneously=2E
  * @param hold description
  */
-void reliable_init(str=
uct reliable *rel, int buf_size, int offset, int array_size, bool hold);
+v=
oid reliable_init(struct reliable *rel, size_t buf_size, int offset, int ar=
ray_size, bool hold);
 
 /**
  * Free allocated memory associated with a re=
liable structure and the pointer

-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2418?usp=3Demail
To unsubscribe, or for help writing m=
ail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ger=
rit-MessageType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerri=
t-Change-Id: I027a4a354b355f562849b20a893f3121946b9ad2
Gerrit-Change-Number=
: 2418
Gerrit-PatchSet: 3
Gerrit-Owner: Frank Lichtenheld <frank@lichtenhel=
d=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-d=
evel <openvpn-devel@lists=2Esourceforge=2Enet>

--1F3YhIwb8Bo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2418?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">mtu: Make BUF_SIZE a size_t to avo=
id conversion warnings<br><br>It is only used as argument to calls of alloc=
_buf(_gc)<br>so it should be size_t everywhere=2E In the case of<br>reliabl=
e_init this call was indirect, so change the<br>buf_size param to be size_t=
 as well=2E<br><br>Change-Id: I027a4a354b355f562849b20a893f3121946b9ad2<br>=
Signed-off-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-b=
y: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2418<br>Message-Id: &lt;20261211152600=2E20=
484-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/=
openvpn-devel@lists=2Esourceforge=2Enet/msg42638=2Ehtml<br>Signed-off-by: G=
ert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/mtu=2Eh=
<br>M src/openvpn/reliable=2Ec<br>M src/openvpn/reliable=2Eh<br>3 files cha=
nged, 3 insertions(+), 3 deletions(-)<br><br></pre>
<pre style=3D"font-fami=
ly: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/ope=
nvpn/mtu=2Eh b/src/openvpn/mtu=2Eh</span><br><span>index 8f07e75=2E=2E5d98f=
fe 100644</span><br><span>--- a/src/openvpn/mtu=2Eh</span><br><span>+++ b/s=
rc/openvpn/mtu=2Eh</span><br><span>@@ -185,7 +185,7 @@</span><br><span>  * =
data=2E Also crypto needs an extra block for encryption=2E Therefore tailro=
om is</span><br><span>  * larger than the headroom=2E</span><br><span>  */<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define BUF_SIZE(f) ((=
f)-&gt;buf=2Eheadroom + (f)-&gt;buf=2Epayload_size + (f)-&gt;buf=2Etailroom=
)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define BUF_SIZE(f=
) ((size_t)((f)-&gt;buf=2Eheadroom + (f)-&gt;buf=2Epayload_size + (f)-&gt;b=
uf=2Etailroom))</span><br><span> </span><br><span> /*</span><br><span>  * F=
unction prototypes=2E</span><br><span>diff --git a/src/openvpn/reliable=2Ec=
 b/src/openvpn/reliable=2Ec</span><br><span>index b045b1f=2E=2E21aed2f 1006=
44</span><br><span>--- a/src/openvpn/reliable=2Ec</span><br><span>+++ b/src=
/openvpn/reliable=2Ec</span><br><span>@@ -317,7 +317,7 @@</span><br><span> =
#endif</span><br><span> </span><br><span> void</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-reliable_init(struct reliable *rel, int buf_size, =
int offset, int array_size, bool hold)</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+reliable_init(struct reliable *rel, size_t buf_size, int=
 offset, int array_size, bool hold)</span><br><span> {</span><br><span>    =
 CLEAR(*rel);</span><br><span>     ASSERT(array_size &gt; 0 &amp;&amp; arra=
y_size &lt;=3D RELIABLE_CAPACITY);</span><br><span>diff --git a/src/openvpn=
/reliable=2Eh b/src/openvpn/reliable=2Eh</span><br><span>index 7b6fced=2E=
=2E7f05d3e 100644</span><br><span>--- a/src/openvpn/reliable=2Eh</span><br>=
<span>+++ b/src/openvpn/reliable=2Eh</span><br><span>@@ -262,7 +262,7 @@</s=
pan><br><span>  *     structure can store simultaneously=2E</span><br><span=
>  * @param hold description</span><br><span>  */</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-void reliable_init(struct reliable *rel, int bu=
f_size, int offset, int array_size, bool hold);</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+void reliable_init(struct reliable *rel, size_t=
 buf_size, int offset, int array_size, bool hold);</span><br><span> </span>=
<br><span> /**</span><br><span>  * Free allocated memory associated with a =
reliable structure and the pointer</span><br></pre><p>To view, visit <a hre=
f=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail">change 24=
18</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=3D=
"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none">=
 Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id=
: I027a4a354b355f562849b20a893f3121946b9ad2 </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Number: 2418 </div>
<div style=3D"display:none"> Gerrit-=
PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lichten=
held &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@m=
ailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-dev=
el &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--1F3YhIwb8Bo=--


--===============7753293379346428457==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7753293379346428457==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7753293379346428457==--

