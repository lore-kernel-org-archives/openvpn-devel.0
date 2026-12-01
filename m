Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9922606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ETaFtgK8;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VxWoDKAh;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YNQ8qQoi;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gY6LkR+z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zulV633cythhjWvTyXUTdG0iOT2OBeD5665d1RK3z8o=; b=ETaFtgK8GoArntbXI98o1Vu5ku
	aPvyVM2PplqX++i4675v6pDaf6R7ykZPPwjeS6XK0ViFKyDfD1h+JWrP6NktvGxznJPYTLvGYvFRy
	wY4nDjLc71jBsH0mVMzbkBlRJvAMo3b4UvV/zrL41fISbWPI9dIhA5Comtl3VunwgjQw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYQxj-000000004Z1-48Pe;
	Tue, 01 Dec 2026 16:44:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYQxj-000000004Ys-1BOE
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 16:44:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4D7PKIW/fsQIXjoJ0ImWbDLBm+eq6iM3NLSmsDBG3aU=; b=VxWoDKAhSkrp3zMEKntMS41fAe
 BtyBdPymn4YYMdu4KIIdBy/Pqi49Q7ZF96EpkuEPFcJSVAf5+h/ZxB1ZdpjzxBoLp/UmScFEaUKkV
 aXnlfSx0KUfotL9KXuCM8dK1UewKFv3Xp+6eEIvUxLj0fSgkM5wVQctJLfu1SoZXotj8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4D7PKIW/fsQIXjoJ0ImWbDLBm+eq6iM3NLSmsDBG3aU=; b=YNQ8qQoi3CDxYHwlrCBD3xHkb3
 5oTKZcMY68cNFRFgaYblanpeOOBBwJBmmt7HSdFN46rPr1n83YTITvFGTplhUtk6gahnqLBlVUmhZ
 JzAIr72iJUgaFQiMFQrQZ4hj6Gt5qphfomUf29gQAKwEhXlnC5UAZOtz0iqMPa4W239c=;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYQxg-000000002Yb-05eO for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 16:44:15 +0000
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so8123188f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 08:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796143445; x=1796748245; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4D7PKIW/fsQIXjoJ0ImWbDLBm+eq6iM3NLSmsDBG3aU=;
 b=gY6LkR+zecaTmyQwlMo9XdBvHOhasPeQ8d5vydkf7YtI4k0kXVhfnwGBTwyKlx2uDO
 PUzRsySrPkHFPOeBxZBqfSk5SzpQDTPZglqSwrilU1pN54mnkhMEkV9Q0sxY/ZKuAG1L
 nN5KJEM/B7Az766TEbSM1tFAQIIAHTHnl0kVQD2lAQlumKiY9g8ifnnuolw/BtmnF3I0
 Tkf1PaVcjzr6fmUcLi8t7IqzNLW5GMc24GpysXNXzZFi4Fqd8zfTsMh3O8psHJezJvhT
 6T3qOU1m0020s5XPqNLeElgmyx1HQmBxe/H6eQlqCLpsjsrahNn8MJMb384pLzzkC2GR
 ZV9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796143445; x=1796748245;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=4D7PKIW/fsQIXjoJ0ImWbDLBm+eq6iM3NLSmsDBG3aU=;
 b=sP6GFAzE1eD0EUjNIlQZ/ybe/anV5yFNsoesR/WRmPw3m10vl/bJW6JFWPVpSuYhVU
 XlPZc3Gh8UTqNcULKjWW34kfd5LqrkHAVR40cZfKaewZOH5exCpchan5/gQZDqhZaOGt
 dnPtY27FakV2441w9JTfcVCuA9w/Nh0OB2Q3HMQVh0BN6Vp53u5BmsvBrvhLr0QEL8zK
 Ukn1u22VhQ/vcArEwx04hTgAkbNNF6hwKLtVpZQ7fM2GYC+IIVUuiI+tUugclXn7b03l
 DwFcWGv2Vf05PHmeSspZhAHRkrIkU8i5yROrAZrfDn7YLQS53/4h8P0EJvbAhmTp+GOc
 vFxw==
X-Gm-Message-State: APuU4Z+hFgGbK243qD3XAssd7I3KMNtJzAXVvkFFk1wf45ceMYuFzfUl
 0vj+booswpdAV6ka/7YFmYBkRWZohtPR97jIyyrQjvSl8ALSA/wixGWyZDt3WqLtbBNqsEmH52O
 5L5/iW107wlRNC3SxeZT7bJ8O96cuBeeXsDuvYHHX+FpEHEyveHfa2jH5l+N7sZl2SB3+
X-Gm-Gg: AZFdTZeHVQsDxdZSwx61DMmjMdvVCX+Nr5rgCaUEpLheRU9xroR/+Zbo48urLubzSHw
 lgUhUCo57qZC7u856kc7VX68/U0AG4rlUZ+g181KbH/0PwnAjmq/8JN6hAKOQ0PUUDSHiYq/AvX
 co9Eo07/9+CxQCKX98p3kf1C4b8ZnbEHSRb6vqWQaQy1ErB8YRCBKjWN+TDnVXsL4agI/1Liaic
 SSUcwpPbGxZUzrS0qLPtIHmQEPZIoY0Vs2j9baSEsUs1wd7bdcztmH/OGC51wH0EAO2DQsvDdAU
 YquM1FA8Xs9KGk/y91EhOQPApxyd50Wd4jpyvMpIIkQDnRZAidHi+pidQEL9/RNrguW0DXzoXF8
 a1LTIJ+/STNqiHFWmyVm8cXQOITcczyfQ2SLJr/TrN2rtEXg78krIXooTxKlKXTLLmd6QGl7Zri
 eJ6C/hCXs55hUfSArot3wbQ1fFfRrVGHVWKhg85gIxgE4RqXUTAIMVfjEDZjuRGbICfGI3llLOj
 HjFVfAIAz5x13d6xnd6d1wltBrOku+xJVINxQow39tcoMWeJZj2pOf/5jOWdR55B768vhK8CxX9
 oy6rZ2KLL48/TEYhNO1JLo7UApbmlbHY8AkznV2MTx7dEhWLWzCPRXvvsjerQRLD4rr+08HvT96
 UjzwNCCq9N5vCY1UKwLc3Hfi4MuNWLO685igW1ESmk1YVnU+E4AFIzAjq3APfGMGca0OFXbU/6Z
 9hD7KgjDSZgZNTow==
X-Received: by 2002:adf:e014:0:20b0:491:8462:20cc with SMTP id
 ffacd0b85a97d-4abb400c0cbmr56160645f8f.37.1796143445055; 
 Tue, 01 Dec 2026 08:44:05 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61f558sm73930787f8f.58.2026.12.01.08.44.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:44:04 -0800 (PST)
X-Google-Original-From: "Name of user not set (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 16:44:02 +0000
To: Selva Nair <selva.nair@gmail.com>, Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 8
X-Gerrit-Change-Id: I09e55085cde6dbc0040e111a42128527d59832b8
X-Gerrit-Change-Number: 2148
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2148?usp=email>
X-Gerrit-Commit: 23523b26a61933863981bb3752e320d1a13fa109
In-Reply-To: <gerrit.1794059437000.I09e55085cde6dbc0040e111a42128527d59832b8@gerrit.openvpn.net>
References: <gerrit.1794059437000.I09e55085cde6dbc0040e111a42128527d59832b8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDU5NDM3MDAwLkkwOWU1NTA4NWNkZTZkYmMwMDQwZTExMWE0MjEyODUyN2Q1OTgzMmI4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d018ff7d4c99185b6f8e8e912992dc935e8e2848-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYQxg-000000002Yb-05eO
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Implement multiline
 responses for pkcs11-id commands
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Name of user not set \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: opidopiopi@gmail.com, arne-openvpn@rfc2549.org, selva.nair@gmail.com,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 yura.uddr@gmail.com, gert@greenie.muc.de
Cc: "Name of user not set \(Code Review\)" <gerrit@openvpn.net>,
 Yuriy Darnobyt <yura.uddr@gmail.com>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============2880232678068184982=="
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MIME_HTML_MOSTLY,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2880232678068184982==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="0Fd2RjRehAg="; charset=UTF-8

--0Fd2RjRehAg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Gert=
 Doering, Selva Nair, Yuriy Darnobyt, opidopiopi@gmail=2Ecom=2E

Hello Arne=
 Schwabe, Gert Doering, Selva Nair, 

I'd like you to reexamine a change=2E=
 Please visit

    https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?usp=3Dem=
ail

to look at the new patch set (#8)=2E

The following approvals got outd=
ated and were removed:
Code-Review+2 by Selva Nair, Code-Review-1 by Gert D=
oering

The change is no longer submittable: Code-Review and checks~ChecksS=
ubmitRule are unsatisfied now=2E


Change subject: Implement multiline resp=
onses for pkcs11-id commands
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

Implement multiline responses for pkcs11-id commands

Resp=
onses to the management interface commands pkcs11-id-[get|count] did
not fo=
llow the standard syntax, but instead looked like notifications=2E

Introdu=
ce a new management interface version so that clients announcing
versions >=
=3D 7 will receive responses in the new format while keeping
compatibility =
for older client versions=2E

If a client announces a management version >=
=3D 7 the responses conform to
the common multiline + END syntax=2E At the =
same time, it is now possible
to query all PKCS#11 ids using "all" or a ran=
ge from "start" to
"end" - 1=2E Failures to retrieve an id will return a pa=
rtial response
terminated by an "ERROR" message including the erroneous ind=
ex=2E
The response format for pkcs11-id-get was changed to return a comma
s=
eparated list (index,id,cert_blob) which is easier to parse=2E

Change-Id: =
I09e55085cde6dbc0040e111a42128527d59832b8
Signed-off-by: Marvin Wunderlich =
<opidopiopi@gmail=2Ecom>
---
M doc/management-notes=2Etxt
M src/openvpn/man=
age=2Ec
M src/openvpn/manage=2Eh
3 files changed, 164 insertions(+), 21 del=
etions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chan=
ges/48/2148/8

diff --git a/doc/management-notes=2Etxt b/doc/management-not=
es=2Etxt
index a98b45f=2E=2E8c8c52e 100644
--- a/doc/management-notes=2Etxt=

+++ b/doc/management-notes=2Etxt
@@ -617,23 +617,109 @@
 COMMAND -- pkcs11=
-id-count  (OpenVPN 2=2E1 or higher)
 -------------------------------------=
--------------
 
-Retrieve available number of certificates=2E
+Retrieve av=
ailable number of PKCS#11 certificates=2E
+
+For management client versions=
 <7:
+
+     pkcs11-id-count
+
+The reply is ">PKCS11ID-COUNT:<count>"=2E
 =

 Example:
 
      pkcs11-id-count
      >PKCS11ID-COUNT:5
 
+For managemen=
t client versions >=3D 7:
+
+     pkcs11-id-count
+
+The reply is a decimal=
 count followed by "END" on a separate line=2E
+
+Example:
+
+     pkcs11-i=
d-count
+     5
+     END
+
 COMMAND -- pkcs11-id-get  (OpenVPN 2=2E1 or hi=
gher)
 -------------------------------------------------
 
+Retrieve PKCS#1=
1 certificates=2E
+
+For management client versions < 7:
+
+  pkcs11-id-get=
 <index>
+
 Retrieve certificate by index, the ID string should be provided=

 as PKCS#11 identity, the blob is a base 64 encoded certificate=2E
 
 Exam=
ple:
 
      pkcs11-id-get 1
-     PKCS11ID-ENTRY:'1', ID:'<snip>', BLOB:'<=
snip>'
+     >PKCS11ID-ENTRY:'1', ID:'<id>', BLOB:'<blob>'
+
+For managemen=
t client versions >=3D 7:
+
+  pkcs11-id-get <index>
+  pkcs11-id-get <star=
t> <end>
+  pkcs11-id-get all
+
+Retrieve a single PKCS#11 certificate at i=
ndex <index> or multiple
+PKCS#11 certificates from index <start> to <end>-=
1=2E Alternatively
+<start> =3D "all" retrieves all PKCS#11 certificates=2E=
 A comma separated
+list including index, PKCS#11 id and the base 64 encode=
d certificate
+will be returned=2E If any id retrieval results in a failure=
, the returned
+list will be partial and terminated by "ERROR: =2E=2E" inst=
ead of "END"=2E
+The "ERROR" message will include the index of failure=2E
+=

+Example 1:
+
+  Management interface client sends:
+
+    pkcs11-id-get 1=

+
+  OpenVPN daemon responds with:
+
+    1,<id>,<blob>
+    END
+
+Exampl=
e 2:
+
+  Management interface client sends:
+
+    pkcs11-id-get 1 3
+
+  =
OpenVPN daemon responds with:
+
+    1,<id_a>,<blob_a>
+    2,<id_b>,<blob_=
b>
+    END
+
+Example 3:
+
+  Management interface client sends:
+
+    pk=
cs11-id-get all
+
+  OpenVPN daemon with 3 PKCS#11 certificates responds wi=
th:
+
+    0,<id_a>,<blob_a>
+    1,<id_b>,<blob_b>
+    2,<id_c>,<blob_c>
=
+    END
+
+Example 4:
+
+  Management interface client sends:
+
+    pkcs1=
1-id-get all
+
+  OpenVPN daemon with 3 PKCS#11 certificates fails to retri=
eve index 1
+
+    0,<id_a>,<blob_a>
+    ERROR: Failed to load PKCS#11 id =
at index: 1
+
 
 COMMAND -- client-auth  (OpenVPN 2=2E1 or higher)
 -------=
----------------------------------------
@@ -1240,7 +1326,7 @@
     "ERROR:=
 [text]"=2E
 
 (2) For commands which print multiple lines of output,
-    =
the last line will be "END"=2E
+    the last line will be "END" or "ERROR: =
[text]"=2E
 
 (3) Real-time messages will be in the form ">[source]:[text]"=
,
     where source is "CLIENT", "ECHO", "FATAL", "HOLD", "INFO", "LOG",
di=
ff --git a/src/openvpn/manage=2Ec b/src/openvpn/manage=2Ec
index 37e9b75=2E=
=2Ee274cc4 100644
--- a/src/openvpn/manage=2Ec
+++ b/src/openvpn/manage=2Ec=

@@ -74,6 +74,7 @@
     MCV_USERNAME_ONLY =3D 4,
     MCV_MULTILINE_PASSWOR=
D =3D 5,
     MCV_PREFERRED_USERNAME =3D 6,
+    MCV_MULTILINE_PKCS11_RESPO=
NSE =3D 7,
 };
 
 struct management *management; /* GLOBAL */
@@ -120,7 +12=
1,8 @@
     msg(M_CLIENT, "pid                    : Show process ID of the =
current OpenVPN process=2E");
 #ifdef ENABLE_PKCS11
     msg(M_CLIENT, "pkc=
s11-id-count        : Get number of available PKCS#11 identities=2E");
-   =
 msg(M_CLIENT, "pkcs11-id-get index    : Get PKCS#11 identity at index=2E")=
;
+    msg(M_CLIENT, "pkcs11-id-get i|all [j] : Get PKCS#11 identity at ind=
ex =3D i=2E");
+    msg(M_CLIENT, "                          For version >=
=3D 7 also i to j-1 or all=2E");
 #endif
     msg(M_CLIENT, "client-auth CI=
D KID    : Authenticate client-id/key-id CID/KID (MULTILINE)");
     msg(M_=
CLIENT, "client-auth-nt CID KID : Authenticate client-id/key-id CID/KID");
=
@@ -894,26 +896,81 @@
 static void
 man_pkcs11_id_count(const struct manage=
ment *man)
 {
-    msg(M_CLIENT, ">PKCS11ID-COUNT:%d", pkcs11_management_id=
_count());
-}
-
-static void
-man_pkcs11_id_get(struct management *man, con=
st int index)
-{
-    char *id =3D NULL;
-    char *base64 =3D NULL;
-
-   =
 if (pkcs11_management_id_get(index, &id, &base64))
+    if (man->connectio=
n=2Eclient_version >=3D MCV_MULTILINE_PKCS11_RESPONSE)
     {
-        msg(=
M_CLIENT, ">PKCS11ID-ENTRY:'%d', ID:'%s', BLOB:'%s'", index, id, base64);
+=
        msg(M_CLIENT, "%d", pkcs11_management_id_count());
+        msg(M_C=
LIENT, "END");
     }
     else
     {
-        msg(M_CLIENT, ">PKCS11ID-EN=
TRY:'%d'", index);
+        msg(M_CLIENT, ">PKCS11ID-COUNT:%d", pkcs11_mana=
gement_id_count());
+    }
+}
+
+static void
+man_pkcs11_id_get(struct mana=
gement *man, const char *p1, const char *p2)
+{
+    ASSERT(p1);
+
+    if =
((streq(p1, "all") || p2 !=3D NULL) && man->connection=2Eclient_version < M=
CV_MULTILINE_PKCS11_RESPONSE)
+    {
+        msg(M_CLIENT, "ERROR: Listing=
 multiple ids is only supported for version >=3D %d", MCV_MULTILINE_PKCS11_=
RESPONSE);
+        return;
     }
 
-    free(id);
-    free(base64);
+   =
 if (man->connection=2Eclient_version >=3D MCV_MULTILINE_PKCS11_RESPONSE)
+=
    {
+        int count =3D pkcs11_management_id_count();
+        int fro=
m =3D atoi(p1);
+        int to =3D p2 ? atoi(p2) : from + 1;
+
+        if=
 (streq(p1, "all"))
+        {
+            from =3D 0;
+            to =3D=
 count;
+        }
+
+        bool error =3D false;
+        for (int i =3D=
 from; i < min_int(to, count) && !error; i++)
+        {
+            char =
*id =3D NULL;
+            char *base64 =3D NULL;
+
+            if (pkcs11=
_management_id_get(i, &id, &base64))
+            {
+                msg(M_=
CLIENT, "%u,%s,%s", i, id, base64);
+            }
+            else
+     =
       {
+                error =3D true;
+                msg(M_CLIENT, "E=
RROR: Failed to load PKCS#11 id at index: %u", i);
+            }
+        =
    free(id);
+            free(base64);
+        }
+        if (!error)
+ =
       {
+            msg(M_CLIENT, "END");
+        }
+    }
+    else
+  =
  {
+        int index =3D atoi(p1);
+
+        char *id =3D NULL;
+       =
 char *base64 =3D NULL;
+
+        if (pkcs11_management_id_get(index, &id,=
 &base64))
+        {
+            msg(M_CLIENT, ">PKCS11ID-ENTRY:'%d', ID:=
'%s', BLOB:'%s'", index, id, base64);
+        }
+        else
+        {
+=
            msg(M_CLIENT, ">PKCS11ID-ENTRY:'%d'", index);
+        }
+     =
   free(id);
+        free(base64);
+    }
 }
 
 #endif /* ifdef ENABLE_PKC=
S11 */
@@ -1813,9 +1870,9 @@
     }
     else if (streq(p[0], "pkcs11-id-ge=
t"))
     {
-        if (man_need(p, 1, 0))
+        if (man_need(p, 1, MN_=
AT_LEAST))
         {
-            man_pkcs11_id_get(man, atoi(p[1]));
+   =
         man_pkcs11_id_get(man, p[1], p[2]);
         }
     }
 #endif
diff=
 --git a/src/openvpn/manage=2Eh b/src/openvpn/manage=2Eh
index 697f830=2E=
=2E7f26a35 100644
--- a/src/openvpn/manage=2Eh
+++ b/src/openvpn/manage=2Eh=

@@ -50,7 +50,7 @@
 #include "socket_util=2Eh"
 #include "mroute=2Eh"
 
-#d=
efine MANAGEMENT_VERSION                  6
+#define MANAGEMENT_VERSION    =
              7
 #define MANAGEMENT_N_PASSWORD_RETRIES       3
 #define MAN=
AGEMENT_LOG_HISTORY_INITIAL_SIZE 100
 #define MANAGEMENT_ECHO_BUFFER_SIZE  =
       100

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
148?usp=3Demail
To unsubscribe, or for help writing mail filters, visit htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpa=
tchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I09e=
55085cde6dbc0040e111a42128527d59832b8
Gerrit-Change-Number: 2148
Gerrit-Pat=
chSet: 8
Gerrit-Owner: opidopiopi@gmail=2Ecom
Gerrit-Reviewer: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-Reviewer: Selva Nair <selva=2Enair@gmail=2Ecom>
Gerrit-=
CC: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: Yuriy Darnobyt <=
yura=2Euddr@gmail=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Eso=
urceforge=2Enet>
Gerrit-Attention: Selva Nair <selva=2Enair@gmail=2Ecom>
Ge=
rrit-Attention: opidopiopi@gmail=2Ecom
Gerrit-Attention: Arne Schwabe <arne=
-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=
=2Ede>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit=
-Attention: Yuriy Darnobyt <yura=2Euddr@gmail=2Ecom>

--0Fd2RjRehAg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Gert Doering, Selva =
Nair, Yuriy Darnobyt, opidopiopi@gmail=2Ecom=2E </p>
<p>opidopiopi@gmail=2E=
com <strong>uploaded patch set #8</strong> to this change=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?usp=3Demail">View Chang=
e</a></p><p>The following approvals got outdated and were removed:
Code-Rev=
iew+2 by Selva Nair, Code-Review-1 by Gert Doering</p><p>The change is no l=
onger submittable: Code-Review and checks~ChecksSubmitRule are unsatisfied =
now=2E</p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; =
white-space: pre-wrap;">Implement multiline responses for pkcs11-id command=
s<br><br>Responses to the management interface commands pkcs11-id-[get|coun=
t] did<br>not follow the standard syntax, but instead looked like notificat=
ions=2E<br><br>Introduce a new management interface version so that clients=
 announcing<br>versions &gt;=3D 7 will receive responses in the new format =
while keeping<br>compatibility for older client versions=2E<br><br>If a cli=
ent announces a management version &gt;=3D 7 the responses conform to<br>th=
e common multiline + END syntax=2E At the same time, it is now possible<br>=
to query all PKCS#11 ids using &quot;all&quot; or a range from &quot;start&=
quot; to<br>&quot;end&quot; - 1=2E Failures to retrieve an id will return a=
 partial response<br>terminated by an &quot;ERROR&quot; message including t=
he erroneous index=2E<br>The response format for pkcs11-id-get was changed =
to return a comma<br>separated list (index,id,cert_blob) which is easier to=
 parse=2E<br><br>Change-Id: I09e55085cde6dbc0040e111a42128527d59832b8<br>Si=
gned-off-by: Marvin Wunderlich &lt;opidopiopi@gmail=2Ecom&gt;<br>---<br>M d=
oc/management-notes=2Etxt<br>M src/openvpn/manage=2Ec<br>M src/openvpn/mana=
ge=2Eh<br>3 files changed, 164 insertions(+), 21 deletions(-)<br><br></pre>=
<pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-spac=
e: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chan=
ges/48/2148/8</pre><pre style=3D"font-family: monospace,monospace; white-sp=
ace: pre-wrap;"><span>diff --git a/doc/management-notes=2Etxt b/doc/managem=
ent-notes=2Etxt</span><br><span>index a98b45f=2E=2E8c8c52e 100644</span><br=
><span>--- a/doc/management-notes=2Etxt</span><br><span>+++ b/doc/managemen=
t-notes=2Etxt</span><br><span>@@ -617,23 +617,109 @@</span><br><span> COMMA=
ND -- pkcs11-id-count  (OpenVPN 2=2E1 or higher)</span><br><span> ---------=
------------------------------------------</span><br><span> </span><br><spa=
n style=3D"color: hsl(0, 100%, 40%);">-Retrieve available number of certifi=
cates=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+Retrieve av=
ailable number of PKCS#11 certificates=2E</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+For management client versions &lt;7:</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+     pkcs11-id-count</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+The reply is &qu=
ot;&gt;PKCS11ID-COUNT:&lt;count&gt;&quot;=2E</span><br><span> </span><br><s=
pan> Example:</span><br><span> </span><br><span>      pkcs11-id-count</span=
><br><span>      &gt;PKCS11ID-COUNT:5</span><br><span> </span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+For management client versions &gt;=3D =
7:</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+     pkcs11-id-count</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+The reply is a decimal count followed by &quot;END&quo=
t; on a separate line=2E</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+Example:</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+     pkcs11-id-count</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+     5</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+     END</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span> COMMAND -- pkcs11-id-get  (OpenVPN 2=2E1 or hig=
her)</span><br><span> -------------------------------------------------</sp=
an><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+Retri=
eve PKCS#11 certificates=2E</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+For managem=
ent client versions &lt; 7:</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  pkcs11-id=
-get &lt;index&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+<=
/span><br><span> Retrieve certificate by index, the ID string should be pro=
vided</span><br><span> as PKCS#11 identity, the blob is a base 64 encoded c=
ertificate=2E</span><br><span> </span><br><span> Example:</span><br><span> =
</span><br><span>      pkcs11-id-get 1</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-     PKCS11ID-ENTRY:&#39;1&#39;, ID:&#39;&lt;snip&gt;&#39;=
, BLOB:&#39;&lt;snip&gt;&#39;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+     &gt;PKCS11ID-ENTRY:&#39;1&#39;, ID:&#39;&lt;id&gt;&#39;, BLO=
B:&#39;&lt;blob&gt;&#39;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+For management=
 client versions &gt;=3D 7:</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  pkcs11-id=
-get &lt;index&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
 pkcs11-id-get &lt;start&gt; &lt;end&gt;</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+  pkcs11-id-get all</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+Retrieve a single PKCS#11 certificate at index &lt;index&gt; or multiple<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+PKCS#11 certificates=
 from index &lt;start&gt; to &lt;end&gt;-1=2E Alternatively</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+&lt;start&gt; =3D &quot;all&quot; r=
etrieves all PKCS#11 certificates=2E A comma separated</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+list including index, PKCS#11 id and the=
 base 64 encoded certificate</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+will be returned=2E If any id retrieval results in a failure, the =
returned</span><br><span style=3D"color: hsl(120, 100%, 40%);">+list will b=
e partial and terminated by &quot;ERROR: =2E=2E&quot; instead of &quot;END&=
quot;=2E</span><br><span style=3D"color: hsl(120, 100%, 40%);">+The &quot;E=
RROR&quot; message will include the index of failure=2E</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+Example 1:</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Managemen=
t interface client sends:</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    pkcs11-id=
-get 1</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+  OpenVPN daemon responds with:<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    1,&lt;id&gt;,&lt;blob&gt;</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+    END</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120,=
 100%, 40%);">+Example 2:</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Management =
interface client sends:</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    pkcs11-id-g=
et 1 3</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+  OpenVPN daemon responds with:<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    1,&lt;id_a&gt;,&lt;blob_a&gt;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    2,&lt;id_b&gt;,&lt;bl=
ob_b&gt;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    END</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+Example 3:</span><br><span style=3D"color=
: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+  Management interface client sends:</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    pkcs11-id-get all</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  OpenVPN dae=
mon with 3 PKCS#11 certificates responds with:</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    0,&lt;id_a&gt;,&lt;blob_a&gt;</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    1,&lt;id_b&gt;,&lt;blob_b&gt;</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+    2,&lt;id_c&gt;,&lt;blob_c&gt;</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    END</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+Example 4:</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+  Managem=
ent interface client sends:</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    pkcs11-=
id-get all</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+  OpenVPN daemon with 3 PKCS=
#11 certificates fails to retrieve index 1</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    0,&lt;id_a&gt;,&lt;blob_a&gt;</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    ERROR: Failed to load PKCS#11 id at index: 1</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span> </span><br=
><span> COMMAND -- client-auth  (OpenVPN 2=2E1 or higher)</span><br><span> =
-----------------------------------------------</span><br><span>@@ -1240,7 =
+1326,7 @@</span><br><span>     &quot;ERROR: [text]&quot;=2E</span><br><spa=
n> </span><br><span> (2) For commands which print multiple lines of output,=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    the last line wil=
l be &quot;END&quot;=2E</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    the last line will be &quot;END&quot; or &quot;ERROR: [text]&quot;=
=2E</span><br><span> </span><br><span> (3) Real-time messages will be in th=
e form &quot;&gt;[source]:[text]&quot;,</span><br><span>     where source i=
s &quot;CLIENT&quot;, &quot;ECHO&quot;, &quot;FATAL&quot;, &quot;HOLD&quot;=
, &quot;INFO&quot;, &quot;LOG&quot;,</span><br><span>diff --git a/src/openv=
pn/manage=2Ec b/src/openvpn/manage=2Ec</span><br><span>index 37e9b75=2E=2Ee=
274cc4 100644</span><br><span>--- a/src/openvpn/manage=2Ec</span><br><span>=
+++ b/src/openvpn/manage=2Ec</span><br><span>@@ -74,6 +74,7 @@</span><br><s=
pan>     MCV_USERNAME_ONLY =3D 4,</span><br><span>     MCV_MULTILINE_PASSWO=
RD =3D 5,</span><br><span>     MCV_PREFERRED_USERNAME =3D 6,</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    MCV_MULTILINE_PKCS11_RESPONSE =
=3D 7,</span><br><span> };</span><br><span> </span><br><span> struct manage=
ment *management; /* GLOBAL */</span><br><span>@@ -120,7 +121,8 @@</span><b=
r><span>     msg(M_CLIENT, &quot;pid                    : Show process ID o=
f the current OpenVPN process=2E&quot;);</span><br><span> #ifdef ENABLE_PKC=
S11</span><br><span>     msg(M_CLIENT, &quot;pkcs11-id-count        : Get n=
umber of available PKCS#11 identities=2E&quot;);</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    msg(M_CLIENT, &quot;pkcs11-id-get index    :=
 Get PKCS#11 identity at index=2E&quot;);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    msg(M_CLIENT, &quot;pkcs11-id-get i|all [j] : Get=
 PKCS#11 identity at index =3D i=2E&quot;);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    msg(M_CLIENT, &quot;                          F=
or version &gt;=3D 7 also i to j-1 or all=2E&quot;);</span><br><span> #endi=
f</span><br><span>     msg(M_CLIENT, &quot;client-auth CID KID    : Authent=
icate client-id/key-id CID/KID (MULTILINE)&quot;);</span><br><span>     msg=
(M_CLIENT, &quot;client-auth-nt CID KID : Authenticate client-id/key-id CID=
/KID&quot;);</span><br><span>@@ -894,26 +896,81 @@</span><br><span> static =
void</span><br><span> man_pkcs11_id_count(const struct management *man)</sp=
an><br><span> {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    ms=
g(M_CLIENT, &quot;&gt;PKCS11ID-COUNT:%d&quot;, pkcs11_management_id_count()=
);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-}</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-static void</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-man_pkcs11_id_get(struct management *man, const int index)</span><br><=
span style=3D"color: hsl(0, 100%, 40%);">-{</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-    char *id =3D NULL;</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-    char *base64 =3D NULL;</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-    if (pkcs11_management_id_get(index, &amp;id, &amp;base64))</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+    if (man-&gt;connectio=
n=2Eclient_version &gt;=3D MCV_MULTILINE_PKCS11_RESPONSE)</span><br><span> =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_CL=
IENT, &quot;&gt;PKCS11ID-ENTRY:&#39;%d&#39;, ID:&#39;%s&#39;, BLOB:&#39;%s&=
#39;&quot;, index, id, base64);</span><br><span style=3D"color: hsl(120, 10=
0%, 40%);">+        msg(M_CLIENT, &quot;%d&quot;, pkcs11_management_id_coun=
t());</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_=
CLIENT, &quot;END&quot;);</span><br><span>     }</span><br><span>     else<=
/span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-        msg(M_CLIENT, &quot;&gt;PKCS11ID-ENTRY:&#39;%d&#39;&quot;, index);=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_CLIEN=
T, &quot;&gt;PKCS11ID-COUNT:%d&quot;, pkcs11_management_id_count());</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+st=
atic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+man_pkcs11=
_id_get(struct management *man, const char *p1, const char *p2)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+    ASSERT(p1);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+    if ((streq(p1, &quot;all&quot;) || p2 !=3D NULL) &amp;&amp; man-&gt;=
connection=2Eclient_version &lt; MCV_MULTILINE_PKCS11_RESPONSE)</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+        msg(M_CLIENT, &quot;ERROR: Listing mu=
ltiple ids is only supported for version &gt;=3D %d&quot;, MCV_MULTILINE_PK=
CS11_RESPONSE);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    return;</span><br><span>     }</span><br><span> </span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-    free(id);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-    free(base64);</span><br><span style=3D"color: h=
sl(120, 100%, 40%);">+    if (man-&gt;connection=2Eclient_version &gt;=3D M=
CV_MULTILINE_PKCS11_RESPONSE)</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
    int count =3D pkcs11_management_id_count();</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        int from =3D atoi(p1);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+        int to =3D p2 ? atoi(p2) : f=
rom + 1;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+        if (streq(p1, &quot;al=
l&quot;))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+            from =3D=
 0;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+            to =
=3D count;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+        bool error =3D false;</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+        for (int i =3D from;=
 i &lt; min_int(to, count) &amp;&amp; !error; i++)</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+            char *id =3D NULL;</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            char *base64 =3D NULL;</span>=
<br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"=
color: hsl(120, 100%, 40%);">+            if (pkcs11_management_id_get(i, &=
amp;id, &amp;base64))</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+            {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
            msg(M_CLIENT, &quot;%u,%s,%s&quot;, i, id, base64);</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            else</span><br><span styl=
e=3D"color: hsl(120, 100%, 40%);">+            {</span><br><span style=3D"c=
olor: hsl(120, 100%, 40%);">+                error =3D true;</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+                msg(M_CLIENT, &quo=
t;ERROR: Failed to load PKCS#11 id at index: %u&quot;, i);</span><br><span =
style=3D"color: hsl(120, 100%, 40%);">+            }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            free(id);</span><br><span sty=
le=3D"color: hsl(120, 100%, 40%);">+            free(base64);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (!error)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+            msg(M_CLIENT, &quot;END&quot;);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+    else</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+    {</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       int index =3D atoi(p1);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
char *id =3D NULL;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+ =
       char *base64 =3D NULL;</span><br><span style=3D"color: hsl(120, 100%=
, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        i=
f (pkcs11_management_id_get(index, &amp;id, &amp;base64))</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+            msg(M_CLIENT, &quot;&gt;PKCS11ID-EN=
TRY:&#39;%d&#39;, ID:&#39;%s&#39;, BLOB:&#39;%s&#39;&quot;, index, id, base=
64);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span=
><br><span style=3D"color: hsl(120, 100%, 40%);">+        else</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+            msg(M_CLIENT, &quot;&gt;PKCS1=
1ID-ENTRY:&#39;%d&#39;&quot;, index);</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+        }</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+        free(id);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        free(base64);</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+    }</span><br><span> }</span><br><span> </span><br><span> #endif =
/* ifdef ENABLE_PKCS11 */</span><br><span>@@ -1813,9 +1870,9 @@</span><br><=
span>     }</span><br><span>     else if (streq(p[0], &quot;pkcs11-id-get&q=
uot;))</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-        if (man_need(p, 1, 0))</span><br><span style=3D"color: hsl(=
120, 100%, 40%);">+        if (man_need(p, 1, MN_AT_LEAST))</span><br><span=
>         {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
  man_pkcs11_id_get(man, atoi(p[1]));</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+            man_pkcs11_id_get(man, p[1], p[2]);</span><br=
><span>         }</span><br><span>     }</span><br><span> #endif</span><br>=
<span>diff --git a/src/openvpn/manage=2Eh b/src/openvpn/manage=2Eh</span><b=
r><span>index 697f830=2E=2E7f26a35 100644</span><br><span>--- a/src/openvpn=
/manage=2Eh</span><br><span>+++ b/src/openvpn/manage=2Eh</span><br><span>@@=
 -50,7 +50,7 @@</span><br><span> #include &quot;socket_util=2Eh&quot;</span=
><br><span> #include &quot;mroute=2Eh&quot;</span><br><span> </span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-#define MANAGEMENT_VERSION         =
         6</span><br><span style=3D"color: hsl(120, 100%, 40%);">+#define M=
ANAGEMENT_VERSION                  7</span><br><span> #define MANAGEMENT_N_=
PASSWORD_RETRIES       3</span><br><span> #define MANAGEMENT_LOG_HISTORY_IN=
ITIAL_SIZE 100</span><br><span> #define MANAGEMENT_ECHO_BUFFER_SIZE        =
 100</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2148?usp=3Demail">change 2148</a>=2E To unsubscribe, or =
for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"htt=
p://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=
=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?usp=3Demail"/><meta itemprop=3D"nam=
e" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerr=
it-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Proj=
ect: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </di=
v>
<div style=3D"display:none"> Gerrit-Change-Id: I09e55085cde6dbc0040e111a=
42128527d59832b8 </div>
<div style=3D"display:none"> Gerrit-Change-Number: =
2148 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 8 </div>
<div sty=
le=3D"display:none"> Gerrit-Owner: opidopiopi@gmail=2Ecom </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doerin=
g &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Yuriy Darnobyt &lt;yura=
=2Euddr@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Selva Nair &lt;selva=2Enair@gmail=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: opidopiopi@gmai=
l=2Ecom </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe =
&lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lichtenhe=
ld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Yuriy Da=
rnobyt &lt;yura=2Euddr@gmail=2Ecom&gt; </div>

</body></html>
--0Fd2RjRehAg=--


--===============2880232678068184982==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2880232678068184982==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2880232678068184982==--

