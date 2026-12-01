Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55EA606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=SjBuSV21;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BfSW3kOy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GUiX4Dfk;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PJQDiufA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=a9fr61KiRMSyKzK43bcf7mjf8iMJEcKFjDXyn3LFjiU=; b=SjBuSV21U+vUuUjoZpLsl2Lfvv
	P8aF3ZsaRH8BjQaY6EIUVvwQDqVg6FH+3Vqrbmshk4yruCeuAA96roWGFFOs6RQGHYIjaRmFbmo0D
	Y/MRv+3FE+S24Z/gH5uk0hrDjxRlzQWQ9u1BfqQ1arCvNemvp8DZknHOcHhoNy2cEIo0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYOkT-0000000047D-2Kwo;
	Tue, 01 Dec 2026 14:22:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYOkR-00000000475-1Z8w
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:22:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7n5GlWzee3Qa6V2yeLryMrL/V4SUEMLeAc2m5uH1LSw=; b=BfSW3kOyc64kxlphSnehJFEYof
 qKRQ+/dtjbuT7vZfXFmtpxVW9WvzCtDCN6SlHfn+FjdjFeJRMJM+qZ8rHtRY0QDQH0j4ZOKJ8HUkB
 Pk7YecDwrbwRAcmojlp4PLIRC7i2NJICFHdREmQX/9SWQjz4HJXAUbMgstGNsRhFgGkk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7n5GlWzee3Qa6V2yeLryMrL/V4SUEMLeAc2m5uH1LSw=; b=GUiX4Dfk1plc0cWwFFMnG2TadU
 Me/7D4WeYTuoUHGqXoBhMQ0mBPlRwDd6/AWk41/HM7r6R+QpUlVa98Rj/CcE3DacpnBRudmN7SiP+
 WByNbQRnaH+MwCPn4Wj3fXugCmAS953y2uhFTFppS6g4u3MaJrJB8f/SDlvQ1yG5tjFU=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYOkP-000000001GP-432q for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:22:23 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so82857385e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 06:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796134935; x=1796739735; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7n5GlWzee3Qa6V2yeLryMrL/V4SUEMLeAc2m5uH1LSw=;
 b=PJQDiufAXlctnpM04tWm17i2pNLXytkTt2UjsLwktQz9V2onCCH/EapiISlPrRaTND
 m1F88losJvq7SYlCtUfzRBbGEuR28muTOtW4tlL7RojBSdWDZ6/3l7C8+X4Gq3rcN/Kq
 ccZSlHRSE317fzBDYeufe+tqdXfD2qUijDhHsZcbg2sfDOB+D18bOpdDd/8cudcK8JNu
 xn38h7tX9df79kLJAnRAdYyQVKFPggZmSIwme0IFORAoISJ4QYpBEhwjNgJIQHIQme/K
 5j/t1HjeUXD1bd6aT+zAeMHFW2DqPx/x8A6IumpmsZjg7kgf9gfPK8ZEXXy9FGNPx5lv
 p4MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134935; x=1796739735;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=7n5GlWzee3Qa6V2yeLryMrL/V4SUEMLeAc2m5uH1LSw=;
 b=YazyeHsAttIx6OmOIKbDJjLWQrCO+CUBfqqmEKsMUAN72qtDa7wsCUUYs0+OpQ9SIY
 lH9V6TjKMQ5/CX7crjkaMch5Zs66enjYzQ5v0nrTEbWfsbC/YzsLDsWfJVP3pWu3IZvq
 lmT6/Sw7FrSrg0VVaoTSTiUSojedE8TbVHSI2NMtXgJniIgxZGdmQqbciBSQB9KkL0Za
 a/Rh5fiSsXP3PmUs3niZIoyyO2AiUHKEOe3PKvaR+A23hlfWKOVe+Y1af3aBOUiUXdzq
 in5rhrwdj+HOZbJxgq9J8neeWWgqxRjN7moLR3k24we5XHfY1LVduk2wS0RjVLasaKeU
 362w==
X-Forwarded-Encrypted: i=1;
 AL+hErHXZ39tG3vG9FXSgINJhYFNc6QJt94SVwjzv1VJDMu73rKl42W3lpWT7J7F6OZ0MtnecO+0+xAol+UTgEeq@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/dNCKMTvv3pSG+hP7OJag21UesyvPJvn2m1dvNRal9cgTnyN57
 FHzmUACOF9lwaQ8LClkJkYah5zYuuWCwgxhLyJYgnkxho4eqkElP4KyxQipuN4Dqm+OfIxyFDSM
 8cFZWEono8mYBhJIcu3sWc7peIneor5RN+MP3NET+ZbPToV6A29Eju1I7ug32ZpEeOKyN
X-Gm-Gg: AZFdTZeAvSzaEnz/ZaOCJrr0T8ajBWGxfvIy8xNSJfuheMhXgd0LqJE5Hd5URNOxdYw
 l5KEF+95pxk5/6I2A8cwAPXBZpYgOLoeRawjlaorurDk16/YOjPX1lpLeGEucp7DwFVRva32siw
 qNUHBjbauWfwyhpysPWwwhlpvbWZAgKVgKUGJpGZMRr9a814lw9zP80MlTwffaeQT6qJlbxaMyc
 MEAgUYTvh1tKu/gvzHj65F3ab88iG+x5AZT3oHUXkfP/igzbJEaCyGM3Kq88Rd2pJabZ11qOQHu
 AlKR+4Hte633fYyryanoiaofuXEM23wvFwFztDmsANv7jdODhlfQUJ694xwGmmIh4p2Jf+8xOXa
 UIpXgXL0jrTJ0d5/qJj+UDWrceNyDqCauuL6mixwEvrVdi1lljt66PeCusxy3BV55StUzPvUYb7
 gIXWesvpZL+mWHcSVfKC60fhA8g52IC51st1SpDJpVb3kUeGjMKZOz2ARaXH1FF2KV/jK76gnTL
 5PsrjmDwidmBcZ1oJA0PnpTIvRex8Fs1DOwcLeCwGsmB4Aak4q9hsfrr0FS7V8DFZbsMPDvyQEV
 2xgs9M8MKuxc756KeiNkKZHJ5ybxhaOB+u/katOgcJVleMR1f3w9GdyVwOh/qWWD6CHWyCb7mqY
 vbjxNX12vJ58keeMAPJNnMOt6saC/yuZUeFif9fFURI7/y47drXRL36USpReM55gFb7k2CbN5aw
 cOY8PopGInu7+11Q==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id
 5b1f17b1804b1-4bb88938dc9mr779663895e9.31.1796134935175; 
 Tue, 01 Dec 2026 06:22:15 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb85399d52sm952110125e9.6.2026.12.01.06.22.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:22:14 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 14:22:14 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b
X-Gerrit-Change-Number: 2368
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2368?usp=email>
X-Gerrit-Commit: 7d4351e84b4c3b204448de76ea5b8ce834515a65
In-Reply-To: <gerrit.1795963604000.Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b@gerrit.openvpn.net>
References: <gerrit.1795963604000.Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTYzNjA0MDAwLkliODhjZWM2ZWI2NzljYTU2YTdmNzJmYmVmZWJmZjA2M2VhZjdjODNiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <18fa02e53ade589b8cc8e3abefb83c8dd717c375-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYOkP-000000001GP-432q
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: CMake: drop the
 no-op --wrap=parse_line for test_networking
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
Content-Type: multipart/mixed; boundary="===============4648690326126365209=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4648690326126365209==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="zdx+CT3ghPY="; charset=UTF-8

--zdx+CT3ghPY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2368?usp=3Demail )

Change subject: CMake: drop the no-op --wra=
p=3Dparse_line for test_networking
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

CMake: drop the no-op --wrap=3Dparse_line for test_n=
etworking

test_networking defines no __wrap_parse_line() and none of its s=
ources
call parse_line()=2E The autotools networking_testdriver never had t=
he
flag=2E

Change-Id: Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b
Signed-off=
-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Frank Lichtenheld <f=
rank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2368
Message-Id: <20261130221558=2E27057-1-gert@greenie=2Emuc=2Ede>
URL=
: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/=
msg42290=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M=
 CMakeLists=2Etxt
1 file changed, 0 insertions(+), 1 deletion(-)




diff -=
-git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index f365b44=2E=2Ed9a0369 10064=
4
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -999,7 +999,6 @@
       =
  )
 
     if (TARGET test_networking)
-        target_link_options(test_ne=
tworking PRIVATE -Wl,--wrap=3Dparse_line)
         target_compile_options(t=
est_networking PRIVATE -UNDEBUG)
         target_link_libraries(test_networ=
king PUBLIC ${RESOLV_LIBRARIES})
         target_sources(test_networking PR=
IVATE

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2368?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Ger=
rit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ib88cec6eb679c=
a56a7f72fbefebff063eaf7c83b
Gerrit-Change-Number: 2368
Gerrit-PatchSet: 2
G=
errit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenhel=
d <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>

--zdx+CT3ghPY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2368?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">CMake: drop the no-op --wrap=3Dpar=
se_line for test_networking<br><br>test_networking defines no __wrap_parse_=
line() and none of its sources<br>call parse_line()=2E The autotools networ=
king_testdriver never had the<br>flag=2E<br><br>Change-Id: Ib88cec6eb679ca5=
6a7f72fbefebff063eaf7c83b<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mai=
lbox=2Eorg&gt;<br>Acked-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&g=
t;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2368<br>Messag=
e-Id: &lt;20261130221558=2E27057-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: http=
s://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg422=
90=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br=
>---<br>M CMakeLists=2Etxt<br>1 file changed, 0 insertions(+), 1 deletion(-=
)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; white-space=
: pre-wrap;"><span>diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt</span><=
br><span>index f365b44=2E=2Ed9a0369 100644</span><br><span>--- a/CMakeLists=
=2Etxt</span><br><span>+++ b/CMakeLists=2Etxt</span><br><span>@@ -999,7 +99=
9,6 @@</span><br><span>         )</span><br><span> </span><br><span>     if=
 (TARGET test_networking)</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-        target_link_options(test_networking PRIVATE -Wl,--wrap=3Dparse_=
line)</span><br><span>         target_compile_options(test_networking PRIVA=
TE -UNDEBUG)</span><br><span>         target_link_libraries(test_networking=
 PUBLIC ${RESOLV_LIBRARIES})</span><br><span>         target_sources(test_n=
etworking PRIVATE</span><br></pre><p>To view, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2368?usp=3Demail">change 2368</a>=2E To unsu=
bscribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2368?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ib88cec6eb679ca56a=
7f72fbefebff063eaf7c83b </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2368 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<=
div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@=
mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel=
@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--zdx+CT3ghPY=--


--===============4648690326126365209==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4648690326126365209==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4648690326126365209==--

