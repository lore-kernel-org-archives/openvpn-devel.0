Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F07606A329
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RLZFc/Bf;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RFN7og+n;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fChH7hI5;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=E9sI3r0X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=wEg8nx3kOumGPo1vXXCQmMakqz+Vma8twdr+BJ66Mxs=; b=RLZFc/BfuwdkVB1MxREMssIuEB
	zkWAWyU/MQislxbWAM1Fizfm+qma7fGwne0yNH0WLdPyC62YcTNFioqiKkpMgXVSVncY9sW8i6MXn
	ncj3fhqiwlhr/rb94WG+la/ZrFMbONhrLOzi/8kl5QFvwnnDq9mZjZva0skFMaui+lZk=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbmPp-000000005iV-07S7;
	Thu, 10 Dec 2026 22:15:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbmPn-000000005iP-2ln8
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 22:15:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1WBwWYLPuJLN58Hj5E9i6LzI3KE3/rSXxoEpu6LUZWc=; b=RFN7og+nRoAgmeVD3OrsZT0nM0
 qR7Cre/nevYHlkdaDzzOFaXJcCepUBAmYWXVaNzl6iM8izMhYPmx9qddvEHP/EsHrECNmKRN0Omec
 mYwWt787d1dZzrqiOuQ45W0ABDHLgG69MnVjMS/8ZwlRIfQjipZOwh8XoBMTEYiOGzHs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1WBwWYLPuJLN58Hj5E9i6LzI3KE3/rSXxoEpu6LUZWc=; b=fChH7hI5BdMvQ9ZkvOTPvcFrG9
 pJdVswp7qd4vQ7bZIICkP5iDOdb9KDZZAG9t33BBG8w1V3PaHZLUvAAA4ZOfvQsZ+f9Hv+Eti0C+k
 jfrnwS/sjSfsXnkofHaSc4vM3tvhY+xdvnbPsKyx9dBYevpfw4vLwbGHkN6OZ704HdQE=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbmPl-0000000089b-3NQZ for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 22:15:03 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so477775e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 14:15:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796940895; x=1797545695; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1WBwWYLPuJLN58Hj5E9i6LzI3KE3/rSXxoEpu6LUZWc=;
 b=E9sI3r0XL5HQY0TeU86gdFBzhNhQdvqVSwuUXZe7UCQ8YfFO9LS2MDcQsnOYvmOinZ
 gqsnOXoDf3lkZj4cZQDoYmm3tKrsLiIvmiFAmp+6KXRXOuIC7bsH0G/90RSM+NSGDc0d
 DnPH95j3Id+yeFjslkFbX8qlpjPZdODxJyJaOD6nnecvshHiMzFaIppJnAYrWQbg5WYR
 WOr/h9+04wBACYZmjWaWZzArdST9WLDWLoy4fPHpOWqlSOhBg4p5/o0Z9BUAhqKdcS0I
 xWebjXYa0fLI3Za29HbsqU6BhXjQOiR6mecH81Epp1L0FjBjsAPBvXU5vRXDlBTwHTDi
 qDDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796940895; x=1797545695;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1WBwWYLPuJLN58Hj5E9i6LzI3KE3/rSXxoEpu6LUZWc=;
 b=l+LsksVZ0NWwDzUuYeZ/+wGCNcdhvMJRfw1Jl0K9PRVkVYA+o4mMvo1P5rWgOopoyd
 SLB6NvoSwBtJmpRH+khsk1ezaGjxzzbwEcoqA/kKKoofgX2fLj52JvBLExzjCJgPMlMU
 +RfcL20m1q5AkHPBr7XyF7i1fX6in1k2gRGuQDye2h/q0A6eNBFtRJxzoUvG86EY/NtE
 onWySeSzzRAwAKSZkkldlLHFOXFCCFGV1noTi6xMCa/CZ5r17fNPudGc/9biNWSsxsUf
 LGJ2t5tSVuAVy7eMCscub/e6BpPVtsj4usCJcEbBeNXW0Qs4RTLMrvBGd6I41GV4jW/G
 5OXQ==
X-Gm-Message-State: APuU4Z8QFl0ji8/Vyu5MbGU45hl+F4Dhc+GiFRO1RLX4G+EBt5zhedU9
 R2YI1v+NvBvV5Hx0837lOyT8OqTQBV2JbSC9PdjpkvFD5rATu8jDxKkIh0MG0MGo1wFIOGsIG5P
 4vaTyyQkPORIptI5paBG647ktPpSh5w0WLMK9vsctHxQH7U9iH/5c3LOKI05zLiu+/8BMBgyQ6P
 mo5UFjyA==
X-Gm-Gg: AZFdTZcpblWGo54Q4lsV0SB2vEJIAGK1u5UFRai281/eSn7iDqbO8OwwyFul3CBY8JV
 zvVzV2ZBAMNgYD8Hvv/RyXSCLWHWSQR0NG6jnoAplVZjtUVW5CCKFwS0nHh+MlvSTb2pSpgQfBI
 f54EN6DIpMYS5eNqL4WsDttJ7NCObxce8K+iigRLoRnjYmoKm3FpG+7ACxiyGucoeP3q5TNFPu0
 DD7GvxE3owZcf4yzN9RNI1L8t4YHtDfcBW3Q5lLZBQHFKxBzsO3b0/kqSw9vieCtK67abmhO1Mi
 f2PXFz1L2gyw07fx/GKGoxFOTnQTEPfKwXj3nNiXbvziB3kPFLXwBd2qTrj9u4QTFwvkRs8mZV1
 cVCjK1IxFxX6xH0ZmzI2bBncxMjZegur2rNd8Mf9O+96QYG0uH7MSI4LvvrtVl2S/RUI3WEld+F
 IzJQaJ/+H7e0fhIgR1lNan8H7AZZBI3tKo7u9ZsFkP+a3bAxx9ojx+QH7NYPEG9IJRboE1hDbiU
 XDAGWnyZ1HiyFzqsLSWERZa4KrGkVZ8oDs/kr6I0QGOzpuAJYOrMe/NtNAndT+eHGcRLJXPyXH2
 wwTNM+yRimLGRzn6qeBfTa5iQybenC5oMxqehPLC3V26cIrqRHJ/U09On8GZkRcmsFesL8jf0uQ
 80Ohfav2OS2W4E06dsHbu64Tfyjev4Fz+xuuXNc1kWqsGcEtRE9q0LBOkZA8jeEjQidpX/H1Vyy
 eNCbhKHsKfkPoSjVQ=
X-Received: by 2002:a05:600c:4445:b0:4a0:20b4:ba93 with SMTP id
 5b1f17b1804b1-4bc286ea2a4mr7582005e9.16.1796940895045; 
 Thu, 10 Dec 2026 14:14:55 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4a86fcsm1076795e9.10.2026.12.10.14.14.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:14:54 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 22:14:54 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I027a4a354b355f562849b20a893f3121946b9ad2
X-Gerrit-Change-Number: 2418
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2418?usp=email>
X-Gerrit-Commit: 1f1533561c24b0e02771c32e63def88548284697
References: <gerrit.1796940890000.I027a4a354b355f562849b20a893f3121946b9ad2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkkwMjdhNGEzNTRiMzU1ZjU2Mjg0OWIyMGE4OTNmMzEyMTk0NmI5YWQyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b9c53528bb902b3cf9a04d3cebc65964918bd000-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbmPl-0000000089b-3NQZ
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
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8566197012497581829=="
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8566197012497581829==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="DW1chW6Ya9s="; charset=UTF-8

--DW1chW6Ya9s=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2418?usp=3Demail

to review the following change=2E
=


Change subject: mtu: Make BUF_SIZE a size_t to avoid conversion warnings
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

mtu: Make BUF=
_SIZE a size_t to avoid conversion warnings

It is only used as argument to=
 calls of alloc_buf(_gc)
so it should be size_t everywhere=2E In the case o=
f
reliable_init this call was indirect, so change the
buf_size param to be =
size_t as well=2E

Change-Id: I027a4a354b355f562849b20a893f3121946b9ad2
Sig=
ned-off-by: Frank Lichtenheld <frank@lichtenheld=2Ecom>
---
M src/openvpn/m=
tu=2Eh
M src/openvpn/reliable=2Ec
M src/openvpn/reliable=2Eh
3 files change=
d, 3 insertions(+), 3 deletions(-)



  git pull ssh://gerrit=2Eopenvpn=2En=
et:29418/openvpn refs/changes/18/2418/1

diff --git a/src/openvpn/mtu=2Eh b=
/src/openvpn/mtu=2Eh
index 8f07e75=2E=2E1b3dbc5 100644
--- a/src/openvpn/mt=
u=2Eh
+++ b/src/openvpn/mtu=2Eh
@@ -185,7 +185,7 @@
  * data=2E Also crypto=
 needs an extra block for encryption=2E Therefore tailroom is
  * larger th=
an the headroom=2E
  */
-#define BUF_SIZE(f) ((f)->buf=2Eheadroom + (f)->bu=
f=2Epayload_size + (f)->buf=2Etailroom)
+#define BUF_SIZE(f) (size_t)((f)->=
buf=2Eheadroom + (f)->buf=2Epayload_size + (f)->buf=2Etailroom)
 
 /*
  * F=
unction prototypes=2E
diff --git a/src/openvpn/reliable=2Ec b/src/openvpn/r=
eliable=2Ec
index b045b1f=2E=2E21aed2f 100644
--- a/src/openvpn/reliable=2E=
c
+++ b/src/openvpn/reliable=2Ec
@@ -317,7 +317,7 @@
 #endif
 
 void
-relia=
ble_init(struct reliable *rel, int buf_size, int offset, int array_size, bo=
ol hold)
+reliable_init(struct reliable *rel, size_t buf_size, int offset, =
int array_size, bool hold)
 {
     CLEAR(*rel);
     ASSERT(array_size > 0 =
&& array_size <=3D RELIABLE_CAPACITY);
diff --git a/src/openvpn/reliable=2E=
h b/src/openvpn/reliable=2Eh
index 7b6fced=2E=2E7f05d3e 100644
--- a/src/op=
envpn/reliable=2Eh
+++ b/src/openvpn/reliable=2Eh
@@ -262,7 +262,7 @@
  *  =
   structure can store simultaneously=2E
  * @param hold description
  */
-=
void reliable_init(struct reliable *rel, int buf_size, int offset, int arra=
y_size, bool hold);
+void reliable_init(struct reliable *rel, size_t buf_si=
ze, int offset, int array_size, bool hold);
 
 /**
  * Free allocated memor=
y associated with a reliable structure and the pointer

-- 
To view, visit =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail
To unsubscribe,=
 or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Ge=
rrit-Branch: master
Gerrit-Change-Id: I027a4a354b355f562849b20a893f3121946b=
9ad2
Gerrit-Change-Number: 2418
Gerrit-PatchSet: 1
Gerrit-Owner: Frank Lich=
tenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefor=
ge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--DW1chW6Ya9s=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Frank Lichtenheld would like =
Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail">View Change</a><=
/p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">mtu: Make BUF_SIZE a size_t to avoid conversion warnings<b=
r><br>It is only used as argument to calls of alloc_buf(_gc)<br>so it shoul=
d be size_t everywhere=2E In the case of<br>reliable_init this call was ind=
irect, so change the<br>buf_size param to be size_t as well=2E<br><br>Chang=
e-Id: I027a4a354b355f562849b20a893f3121946b9ad2<br>Signed-off-by: Frank Lic=
htenheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M src/openvpn/mtu=2Eh<br=
>M src/openvpn/reliable=2Ec<br>M src/openvpn/reliable=2Eh<br>3 files change=
d, 3 insertions(+), 3 deletions(-)<br><br></pre><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/18/2418/1</pre><pre sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff =
--git a/src/openvpn/mtu=2Eh b/src/openvpn/mtu=2Eh</span><br><span>index 8f0=
7e75=2E=2E1b3dbc5 100644</span><br><span>--- a/src/openvpn/mtu=2Eh</span><b=
r><span>+++ b/src/openvpn/mtu=2Eh</span><br><span>@@ -185,7 +185,7 @@</span=
><br><span>  * data=2E Also crypto needs an extra block for encryption=2E T=
herefore tailroom is</span><br><span>  * larger than the headroom=2E</span>=
<br><span>  */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-#define=
 BUF_SIZE(f) ((f)-&gt;buf=2Eheadroom + (f)-&gt;buf=2Epayload_size + (f)-&gt=
;buf=2Etailroom)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#de=
fine BUF_SIZE(f) (size_t)((f)-&gt;buf=2Eheadroom + (f)-&gt;buf=2Epayload_si=
ze + (f)-&gt;buf=2Etailroom)</span><br><span> </span><br><span> /*</span><b=
r><span>  * Function prototypes=2E</span><br><span>diff --git a/src/openvpn=
/reliable=2Ec b/src/openvpn/reliable=2Ec</span><br><span>index b045b1f=2E=
=2E21aed2f 100644</span><br><span>--- a/src/openvpn/reliable=2Ec</span><br>=
<span>+++ b/src/openvpn/reliable=2Ec</span><br><span>@@ -317,7 +317,7 @@</s=
pan><br><span> #endif</span><br><span> </span><br><span> void</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-reliable_init(struct reliable *rel,=
 int buf_size, int offset, int array_size, bool hold)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+reliable_init(struct reliable *rel, size_=
t buf_size, int offset, int array_size, bool hold)</span><br><span> {</span=
><br><span>     CLEAR(*rel);</span><br><span>     ASSERT(array_size &gt; 0 =
&amp;&amp; array_size &lt;=3D RELIABLE_CAPACITY);</span><br><span>diff --gi=
t a/src/openvpn/reliable=2Eh b/src/openvpn/reliable=2Eh</span><br><span>ind=
ex 7b6fced=2E=2E7f05d3e 100644</span><br><span>--- a/src/openvpn/reliable=
=2Eh</span><br><span>+++ b/src/openvpn/reliable=2Eh</span><br><span>@@ -262=
,7 +262,7 @@</span><br><span>  *     structure can store simultaneously=2E<=
/span><br><span>  * @param hold description</span><br><span>  */</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-void reliable_init(struct reliab=
le *rel, int buf_size, int offset, int array_size, bool hold);</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+void reliable_init(struct reliab=
le *rel, size_t buf_size, int offset, int array_size, bool hold);</span><br=
><span> </span><br><span> /**</span><br><span>  * Free allocated memory ass=
ociated with a reliable structure and the pointer</span><br></pre><p>To vie=
w, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3De=
mail">change 2418</a>=2E To unsubscribe, or for help writing mail filters, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setti=
ngs</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage">=
<div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewActi=
on"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2418?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></di=
v></div>

<div style=3D"display:none"> Gerrit-MessageType: newchange </div>=

<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"=
display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ge=
rrit-Change-Id: I027a4a354b355f562849b20a893f3121946b9ad2 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2418 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt=
; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-=
devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Ger=
rit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</bo=
dy></html>
--DW1chW6Ya9s=--


--===============8566197012497581829==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8566197012497581829==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8566197012497581829==--

