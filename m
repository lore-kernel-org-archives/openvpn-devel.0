Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921DF606A683
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=eX8dCron;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=elG/NZyd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lSi+hk2U;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Tt5Wc+8k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8L3G36+hwojrbYm0wOQKt5iCtFCkH3LmtsnB8BjkdBE=; b=eX8dCronowjIFBZf8cWGL8A3hC
	knBxxEd8Zgfv8hEkNkboCSeHWHmkYTZ7am6wrAA0ssdgydMgSJdUO6t+QeBSUDQAtojxvneMo6LOK
	4SaBPTDb0RJh7UiG87yqz7WLdjvSVZMP1Iq7a3dhHriNtU61wQXXrQBdgv9OBiqqQrZI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeZrn-000000007sX-3DJM;
	Fri, 18 Dec 2026 15:27:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeZrm-000000007sR-1oj7
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:27:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5ca0bIP5Nllv6WMs9R3hi1Ke/2fmqYGv+OnfrQLIwGQ=; b=elG/NZyd83/LXfyoMFDPbreVM0
 2Q2KMNrIyAFEpT+Lx432WJbYo3h2ZwvwdWg+zHICHDnx23jDgp/GY5+AakAvZ2PsqdX+TI/QUebvE
 62TnR9rAghI2ABAlj3Ft96TM0qAtIYPvZYXikxJpD4EeVk9mYouQNtj2YiuaHUKddTtw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=5ca0bIP5Nllv6WMs9R3hi1Ke/2fmqYGv+OnfrQLIwGQ=; b=lSi+hk2UlRZmnek0bXX5/Bklv+
 WyBBiz795B4mbYDIwI5A7QHITcugUsVU8hBSzE81nBo0VSQApACt7RvQAJr3rRxs2JuMk/61g0xjv
 nbNchiiuBKlQBexu1Ld9SYD5kAAiI+zQ6n9QrKCTNJAN9buAX6YsonyVgqcelWBjhdiM=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeZrl-000000001cU-1GKI for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 15:27:30 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bc39f8eb98so15186625e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 07:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797607643; x=1798212443; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5ca0bIP5Nllv6WMs9R3hi1Ke/2fmqYGv+OnfrQLIwGQ=;
 b=Tt5Wc+8kZzC/Jz/a28GIVuoBLjxzbxQM0zm2ZH4UepjgVkI7Vq1uTABJcR94Z+o30T
 ioz6ucYfFQI1iJUYbO3Mnm+Rc4Rp/MeGmgweiOZqEZS1Z3Lyj5l3FKQU6OxxiaBMSgXo
 iEX8vUvmkvxiXuPO70pn5TCUvAx3nHQrUch1yxJY+64C9wWdb+yEMpJw8qZiLEmmrsaY
 RaZc6GdHz1e2VDtVMQ8alxj8ou6wUH6326EO5ESo6HFOm2PHW/arMz6gS/VJC3GgRw0J
 3Oq9VBkNN+xPRdfL6PZyZ+QGpcOQ74iSR8GXs58jYNLn03NfElAhn3+C10BSQID9EIbf
 wAeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797607643; x=1798212443;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=5ca0bIP5Nllv6WMs9R3hi1Ke/2fmqYGv+OnfrQLIwGQ=;
 b=nMcHdFPbL0E0+CeQpUk2lzEtWUT7UBiQm/v1QZMhnyXdh1qNhHV9/INx+NC/VOaOGs
 mZV6v/ASVjpRd/wSa9jFCgk6e2wqkptctPCUe6qVPnlT/SJJZwulMeaTVYY3uOfKSUiD
 S+RP1ad4h0dGZewhQolGeIIwpmGgIBrwdnQRNyXyh8+XyH8QyortuEaSDSxKQ4Fy7tvg
 yL2OTL5jV8bVFj58JETRotJtPeJh8qA2A++Bp3gC4Y6rrCKFyDlReTQzlTMR2qNUQWUY
 y//Opgf0/gXeda1tZp1QeXaXBmmy3AfY9E/1eXG5paoEpazphpfRrjLQp0k5cbeBvCvA
 Hxbg==
X-Gm-Message-State: AB4q+uF3heSaZbYkmdkFQz7bNiQ8EBWFmtAO+Rc01Pxq613r9M/hmWAP
 hbZZyICLBsGreXqZMVlplUNWeMpPyljGArxVPe8zP2JywjMeqke5NxtNLyaw/zHEHND9DPLYtuv
 tg4MTNpUoLt07mvMLUhglG7MBEfdsvZpTJB7FKW3oRS1XZ9NKNUDKiqcCeE5BzwO6q8E1
X-Gm-Gg: AZFdTZcjxDMRUSTTEuwwyXhRy1t5RUoplFAb1G5WE8CdQL/rCSF/RQXDpp+4FZI/lEa
 764qbQxB1KuaJ3MdIklmE741iaLH6AV8Szn39CptnZZmwTcUgnJShzw3x/a2FIUlDC2jBR90sXR
 XyAWibMAVVrhbp3Fv9EdI4mOwCkJOli1eHOzgXj3bBBcUn6hnem+lvqKfSLSMJrkuKrplJhkHXl
 1SIpj0DtI5h0F0mnWhxvWTezvLF7RflMEmEl32CvATOYxqrAuAaTtFYcel56l//IBhL4xWEhE0D
 EdcyOL6wuQ5TY/2xMxjWAMJLCRzoL1ZKp71bFQkxy1WbeyXn80BoioK93tNF/UpziwJxnyXnXy+
 Jnb0VKh/z4ihQOScoUOzUr/E2ZGcZvaGEiVjHDs3tt2orocD0EWROHRC8tHm0B/MNCszcW0BQVg
 OiK6aHc75RZzbkyUb0Vt6CsPHDONIf8AGqL8dwrJRMAkizV7Z5bZea1+vVn1TL0pzEA4ymxgo5r
 vMtw0y46LPE/c9J5AHqVpFxuFkoEyE9OPeh94jGmpDE2pOuTBxNzef1RL8avAwsnthcGzv5P9nJ
 sT964BUvEUnhiSdLMis22cWNRzl9V+rz4lDGTTYkR9OBS0Os7TVcdsx7vJ6stwSSTIShOhYEP/a
 0HnyB59g3lffsqPmdY+QY9NA+RswADLHIVJMTMbLKlfSowEYqJjIu/CeSDCJ1p0YoPSs0Haw6ti
 hzdQmTct8eIRH5uFOiCX7gRtuexuA8pMFDlUuHiw==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:7987:fbc4 with SMTP id
 5b1f17b1804b1-4bd9e0cb2a2mr107804275e9.19.1797607642472; 
 Fri, 18 Dec 2026 07:27:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm1794645e9.14.2026.12.18.07.27.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:27:22 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 15:27:21 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408
X-Gerrit-Change-Number: 2429
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2429?usp=email>
X-Gerrit-Commit: 03b3bfab1263a8a56148b9d29aca1c6364a516ee
In-Reply-To: <gerrit.1797264174000.Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408@gerrit.openvpn.net>
References: <gerrit.1797264174000.Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjY0MTc0MDAwLklkNmNiNmUwZDM2NWIzOTg1ZjYxNDIxNTliOGViZjliZGFhZmRkNDA4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <de0f5bcd3fcc2ce1973f57bd4554fedb6fbb946a-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeZrl-000000001cU-1GKI
Subject: [Openvpn-devel] [S] Change in openvpn[master]: cmake: Document that
 minimum version is at least 3.20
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8658220914368386345=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8658220914368386345==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="OZif0/9kOpA="; charset=UTF-8

--OZif0/9kOpA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, R=C4=
=83zvan Cojocaru=2E

Hello Arne Schwabe, R=C4=83zvan Cojocaru, 

I'd like y=
ou to reexamine a change=2E Please visit

    https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2429?usp=3Demail

to look at the new patch set (#2)=2E

The f=
ollowing approvals got outdated and were removed:
Code-Review-1 by R=C4=83z=
van Cojocaru


Change subject: cmake: Document that minimum version is at l=
east 3=2E20
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

c=
make: Document that minimum version is at least 3=2E20

For cmake_path()

R=
eported-by: Aravind O R <aravindor@gmail=2Ecom>
Change-Id: Id6cb6e0d365b398=
5f6142159b8ebf9bdaafdd408
Signed-off-by: Frank Lichtenheld <frank@lichtenhe=
ld=2Ecom>
---
M CMakeLists=2Etxt
1 file changed, 3 insertions(+), 8 deletio=
ns(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/=
29/2429/2

diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index b655d9a=
=2E=2E97aa81b 100644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -1,4 =
+1,4 @@
-cmake_minimum_required(VERSION 3=2E14)
+cmake_minimum_required(VER=
SION 3=2E20)
 set(CMAKE_CONFIGURATION_TYPES "Release;Debug;ASAN")
 project(=
openvpn)
 
@@ -16,7 +16,7 @@
 include(CheckSymbolExists)
 include(CheckIncl=
udeFiles)
 include(CheckCCompilerFlag)
-include(CheckLinkerFlag OPTIONAL)
+=
include(CheckLinkerFlag)
 include(CheckTypeSize)
 include(CheckStructHasMem=
ber)
 include(CheckCSourceCompiles)
@@ -724,12 +724,7 @@
     endif ()
 
  =
   # MSVC and Apple's LLVM ld do not support --wrap
-    # This test requir=
es cmake >=3D 3=2E18, so check if check_linker_flag is
-    # available
-  =
  if (COMMAND check_linker_flag)
-        check_linker_flag(C -Wl,--wrap=3D=
parse_line LD_SUPPORTS_WRAP)
-    endif()
-
+    check_linker_flag(C -Wl,--=
wrap=3Dparse_line LD_SUPPORTS_WRAP)
     # Clang-cl (which is also MSVC) is=
 wrongly detected to support wrap
     if (NOT MSVC AND "${LD_SUPPORTS_WRAP=
}")
         list(APPEND unit_tests

-- 
To view, visit https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2429?usp=3Demail
To unsubscribe, or for help writin=
g mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

=
Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: mast=
er
Gerrit-Change-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408
Gerrit-Chang=
e-Number: 2429
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@li=
chtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>=

Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: o=
penvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <frank@lic=
htenheld=2Ecom>

--OZif0/9kOpA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, R=C4=83zvan Cojocaru=
=2E </p>
<p>Frank Lichtenheld <strong>uploaded patch set #2</strong> to thi=
s change=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/242=
9?usp=3Demail">View Change</a></p><p>The following approvals got outdated a=
nd were removed:
Code-Review-1 by R=C4=83zvan Cojocaru</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">cma=
ke: Document that minimum version is at least 3=2E20<br><br>For cmake_path(=
)<br><br>Reported-by: Aravind O R &lt;aravindor@gmail=2Ecom&gt;<br>Change-I=
d: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408<br>Signed-off-by: Frank Lichte=
nheld &lt;frank@lichtenheld=2Ecom&gt;<br>---<br>M CMakeLists=2Etxt<br>1 fil=
e changed, 3 insertions(+), 8 deletions(-)<br><br></pre><pre class=3D"block=
s" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git p=
ull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/29/2429/2</pre>=
<pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><sp=
an>diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt</span><br><span>index b=
655d9a=2E=2E97aa81b 100644</span><br><span>--- a/CMakeLists=2Etxt</span><br=
><span>+++ b/CMakeLists=2Etxt</span><br><span>@@ -1,4 +1,4 @@</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-cmake_minimum_required(VERSION 3=2E=
14)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+cmake_minimum_re=
quired(VERSION 3=2E20)</span><br><span> set(CMAKE_CONFIGURATION_TYPES &quot=
;Release;Debug;ASAN&quot;)</span><br><span> project(openvpn)</span><br><spa=
n> </span><br><span>@@ -16,7 +16,7 @@</span><br><span> include(CheckSymbolE=
xists)</span><br><span> include(CheckIncludeFiles)</span><br><span> include=
(CheckCCompilerFlag)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-i=
nclude(CheckLinkerFlag OPTIONAL)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+include(CheckLinkerFlag)</span><br><span> include(CheckTypeSiz=
e)</span><br><span> include(CheckStructHasMember)</span><br><span> include(=
CheckCSourceCompiles)</span><br><span>@@ -724,12 +724,7 @@</span><br><span>=
     endif ()</span><br><span> </span><br><span>     # MSVC and Apple&#39;s=
 LLVM ld do not support --wrap</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-    # This test requires cmake &gt;=3D 3=2E18, so check if check_l=
inker_flag is</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    # av=
ailable</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    if (COMMAN=
D check_linker_flag)</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       check_linker_flag(C -Wl,--wrap=3Dparse_line LD_SUPPORTS_WRAP)</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    endif()</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    check_linker_flag(C -Wl,--wrap=3Dparse_line LD_SUPPOR=
TS_WRAP)</span><br><span>     # Clang-cl (which is also MSVC) is wrongly de=
tected to support wrap</span><br><span>     if (NOT MSVC AND &quot;${LD_SUP=
PORTS_WRAP}&quot;)</span><br><span>         list(APPEND unit_tests</span><b=
r></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2429?usp=3Demail">change 2429</a>=2E To unsubscribe, or for help writi=
ng mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eo=
rg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://sche=
ma=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2429?usp=3Demail"/><meta itemprop=3D"name" content=3D"V=
iew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType:=
 newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </=
div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd=
408 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2429 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-ope=
nvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@=
lichtenheld=2Ecom&gt; </div>

</body></html>
--OZif0/9kOpA=--


--===============8658220914368386345==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8658220914368386345==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8658220914368386345==--

