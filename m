Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A22606A32F
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jMGy0NSf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gf28LGwy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=l1/1TsZQ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Q6p2bsoX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U+65GAU9M/c7oMOfzVkyTkwI+e1DA3H7xzv8SBuIaig=; b=jMGy0NSfD6NJxTNUBWCfBj1tnq
	ozoRIVEW6atPtRBSW3LYktxe0sbIRDEAsHaBaRHoDi4unWhAcw9wusSBQAEq5p7/nS34K48anOF9B
	vfmGN6c6b2xArEUsZVICi2zoa+KOaoCnYLen0TJTUCzxXU+FTcoBWlfSxkOmjrYrlX5U=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xed8l-000000005Py-0XM3;
	Fri, 18 Dec 2026 18:57:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xed8h-000000005Po-1EyH
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 18:57:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7zkEaaU1r+PmNqaLhV92dPGc55Bjc5boRwGWBq8z+nc=; b=gf28LGwy1g471Kx+yF3aRA9i31
 qWqs8EEkYyLa1snPCJh/93yz6LFESX8vxKCKVGwFAMUHi+Ghf+DgDHhRi3zvCvtNK821dTyM4ghmp
 W0DXQ/vlyrtYthhgit5W4mQDo/Y0n/A62UvKLP0uyIIBykCnxM4tNFa0pzaxR9PV6FnI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7zkEaaU1r+PmNqaLhV92dPGc55Bjc5boRwGWBq8z+nc=; b=l1/1TsZQBllBBARrBiYCTPL5/Z
 8BWUDTFTpkRztGpAnh3JC0H2FcR4NfP8aEYGjkZyWMfhsNGJ02PgDS5HWHdyBbnNWM1JxVRT4UEke
 St+rwDM8/kHDwdPbvvbKDMXPY49lbEQWMVPwLhauJd+X2zLSRFFkC1HnePFPB+3XrtXA=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xed8e-000000006it-0Wo2 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 18:57:11 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso1507815f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 10:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797620221; x=1798225021; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7zkEaaU1r+PmNqaLhV92dPGc55Bjc5boRwGWBq8z+nc=;
 b=Q6p2bsoXhrW9V3kzjEgryHKehVgqtcLR/RA6zSwpwdp+1oxqs2RKsruvd8P2O3B427
 xU12lhBTTAB67nj4NOisXsvIcw+thVD8s73WsSru5S/yCBcJG9Mww9PIL4a2YatPotlL
 8fOwraO8gmI2R3xlNz49JIeKQMotkTdVDhlQyE97xyNEqS/wmQew5dYtn5Mw8nZIyVm0
 CvRIpou85/yLk1n7ewxlD8eK/LrqdbdrByR475ok7CvPeCMnEdISXO4YQm6wooWTWw+2
 J+k1Narxb67tLzCrb7FqNYb3LNIJZYtF5d5VfjidO1Gc3OcyXhJNRSzXS4WOuT/iE4VG
 ehzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797620221; x=1798225021;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=7zkEaaU1r+PmNqaLhV92dPGc55Bjc5boRwGWBq8z+nc=;
 b=oUaU8IcLsqw3ICrFWD7qmbNXGuUnpV7FYjKqB3WrZ/ZiHETGx1C7r5PNWwS8oJW2qI
 95zHiZHuKDtLV7copmwLjnlz7+Qxi9nv+c0LEoYwgAHET4Eo3YeJzrVo/cbmGbIeX4pY
 X5gS8me0Ayk57P0aUuAkDtRDsWpBiIXGRk3+Z8XnH0XdS+t5uftY57e9tRUCr1vCB0xJ
 nDOc5LT7W5ylxSVuppBNThV3K1vI0LueBfxXs6BQZiowlrj2KAX+nK6jL3Ox0IawIIAy
 LTf+2lH9zo2dVBbcroT0A7wOUo1jZennp3jp9keaGkyJvJp4Bbk5TzirsxL8Y1IuqS7U
 OBcg==
X-Gm-Message-State: AB4q+uGQEGJ1Ric351V2jBbbgYkozRsw0ruMRs4lnrDFETu1uWvRa7zg
 mq6SRv3NsA5JIGBzSi1734RbyIYjgb6pbSTP/61jtTv3rzOPXkMW4h7UdMtLpb27JOf5w6uDSyo
 d6G6OGD7+jH2GoKmRr1CLyxjnRCtfjZd7wf/qrEDAkqXtnlH8a1xc7XH7zgKwuhWrUT2f
X-Gm-Gg: AZFdTZejiZVV1OsDtEvUmFk56pkXNJJLSI4dWEWsVFkWdIrYj1adsWgrc4c76bdK9Tx
 0ArKOyxMhC0fCDtq7aUi762bS9a8ZFioBnyDaFu6JNNeqbHvI5QMCkCyW2ORL1HeWb8P7JY2bi8
 jTdkSNdlKy2tY5DulbP5cNoKZV3GK+o+DpgGQubyCLn+q4PFyQ1FvAk1jTtbgUP0m4NUwGxG/us
 hSxEdvfpi7yVJvKq8POOmHTnE2OWkM/KAy+0ExP6kuSGmq0qkGXAf+zucwKEVHzqHjFRBPYUOHR
 YnZjWEBI4KTxp1EKWPcNZbmBTa1vatnVEXy5/t8w9AnfLUg8OPdBKu7uSFA9hYn9VdmcpvoUfon
 Jzi5m+Ec9CQn3fkNDsta5TPSAYxCYVdSXtrpGGx1UjYxqOtvR0OO4R62s1dU7Jujn32721NR7pz
 FNK/2+axJzFrEPvCy2M1I2PxTAj56uPrGNLL5qb/LdAtNWe+mlrksDpEmdKf6AowoMNTecfuCrU
 b+LqUh5YcRcsDcA7hhctbzur+u2OtHQht9tpNRwXPpkyx1LxgrweMJ3GBIn5kuqXi55TuXZqrln
 LwZxM//wadzG4suNr3n/mMXdjVRi/TZXBxnyyvrsfewwAG1KY1uznNFMwTB5948mdf7VRBXT3Bu
 CXKw9zvToanCMVWF0UV2rpu9cdi04GQQ5eWl0GemiDlNPUCDWXurC5lW4JUTxJPMEcmlhmTsNlw
 954b6giIwZwoNXA2iKjJz98nSnR2fzWyzRR4iAcA==
X-Received: by 2002:a05:600c:470a:b0:4bb:be79:2d with SMTP id
 5b1f17b1804b1-4bda5f4ec71mr66015495e9.12.1797620221363; 
 Fri, 18 Dec 2026 10:57:01 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4edd25sm14152275e9.11.2026.12.18.10.57.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:57:00 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 18:56:59 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408
X-Gerrit-Change-Number: 2429
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2429?usp=email>
X-Gerrit-Commit: 1564f9241e959bbe859b51a9c2e572ccd527d57d
In-Reply-To: <gerrit.1797264174000.Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408@gerrit.openvpn.net>
References: <gerrit.1797264174000.Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MjY0MTc0MDAwLklkNmNiNmUwZDM2NWIzOTg1ZjYxNDIxNTliOGViZjliZGFhZmRkNDA4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7e365c85a442d5fe7904ec0d6f294219f3bb5c7c-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xed8e-000000006it-0Wo2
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
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8800026591714774364=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8800026591714774364==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ezdki8MrWEQ="; charset=UTF-8

--ezdki8MrWEQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
429?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: cmake: Document that=
 minimum version is at least 3=2E20
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

cmake: Document that minimum version is at least 3=
=2E20

For cmake_path()

Reported-by: Aravind O R <aravindor@gmail=2Ecom>
C=
hange-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408
Signed-off-by: Frank Li=
chtenheld <frank@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mail=
box=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429
Mess=
age-Id: <20261218163221=2E7727-1-gert@greenie=2Emuc=2Ede>
URL: https://lore=
=2Ekernel=2Eorg/openvpn-devel/20261218163221=2E7727-1-gert@greenie=2Emuc=2E=
de
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M CMakeLists=
=2Etxt
1 file changed, 3 insertions(+), 8 deletions(-)


  git pull ssh://g=
errit=2Eopenvpn=2Enet:29418/openvpn refs/changes/29/2429/3

diff --git a/CM=
akeLists=2Etxt b/CMakeLists=2Etxt
index b655d9a=2E=2E97aa81b 100644
--- a/C=
MakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -1,4 +1,4 @@
-cmake_minimum_requi=
red(VERSION 3=2E14)
+cmake_minimum_required(VERSION 3=2E20)
 set(CMAKE_CONF=
IGURATION_TYPES "Release;Debug;ASAN")
 project(openvpn)
 
@@ -16,7 +16,7 @@=

 include(CheckSymbolExists)
 include(CheckIncludeFiles)
 include(CheckCCom=
pilerFlag)
-include(CheckLinkerFlag OPTIONAL)
+include(CheckLinkerFlag)
 in=
clude(CheckTypeSize)
 include(CheckStructHasMember)
 include(CheckCSourceCo=
mpiles)
@@ -724,12 +724,7 @@
     endif ()
 
     # MSVC and Apple's LLVM l=
d do not support --wrap
-    # This test requires cmake >=3D 3=2E18, so che=
ck if check_linker_flag is
-    # available
-    if (COMMAND check_linker_f=
lag)
-        check_linker_flag(C -Wl,--wrap=3Dparse_line LD_SUPPORTS_WRAP)=

-    endif()
-
+    check_linker_flag(C -Wl,--wrap=3Dparse_line LD_SUPPORT=
S_WRAP)
     # Clang-cl (which is also MSVC) is wrongly detected to support=
 wrap
     if (NOT MSVC AND "${LD_SUPPORTS_WRAP}")
         list(APPEND uni=
t_tests

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429=
?usp=3Demail
To unsubscribe, or for help writing mail filters, visit https:=
//gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatch=
set
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id6cb6e=
0d365b3985f6142159b8ebf9bdaafdd408
Gerrit-Change-Number: 2429
Gerrit-PatchS=
et: 3
Gerrit-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Revi=
ewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zva=
n Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@=
lists=2Esourceforge=2Enet>

--ezdki8MrWEQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2429?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">cmake: Document that minimum version is at least 3=2E20<br><br>For cmak=
e_path()<br><br>Reported-by: Aravind O R &lt;aravindor@gmail=2Ecom&gt;<br>C=
hange-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408<br>Signed-off-by: Frank=
 Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &=
lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2429<br>Message-Id: &lt;20261218163221=2E7727-1-gert@greenie=2E=
muc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/202612181632=
21=2E7727-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert=
@greenie=2Emuc=2Ede&gt;<br>---<br>M CMakeLists=2Etxt<br>1 file changed, 3 i=
nsertions(+), 8 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerr=
it=2Eopenvpn=2Enet:29418/openvpn refs/changes/29/2429/3</pre><pre style=3D"=
font-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git =
a/CMakeLists=2Etxt b/CMakeLists=2Etxt</span><br><span>index b655d9a=2E=2E97=
aa81b 100644</span><br><span>--- a/CMakeLists=2Etxt</span><br><span>+++ b/C=
MakeLists=2Etxt</span><br><span>@@ -1,4 +1,4 @@</span><br><span style=3D"co=
lor: hsl(0, 100%, 40%);">-cmake_minimum_required(VERSION 3=2E14)</span><br>=
<span style=3D"color: hsl(120, 100%, 40%);">+cmake_minimum_required(VERSION=
 3=2E20)</span><br><span> set(CMAKE_CONFIGURATION_TYPES &quot;Release;Debug=
;ASAN&quot;)</span><br><span> project(openvpn)</span><br><span> </span><br>=
<span>@@ -16,7 +16,7 @@</span><br><span> include(CheckSymbolExists)</span><=
br><span> include(CheckIncludeFiles)</span><br><span> include(CheckCCompile=
rFlag)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-include(CheckLi=
nkerFlag OPTIONAL)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+i=
nclude(CheckLinkerFlag)</span><br><span> include(CheckTypeSize)</span><br><=
span> include(CheckStructHasMember)</span><br><span> include(CheckCSourceCo=
mpiles)</span><br><span>@@ -724,12 +724,7 @@</span><br><span>     endif ()<=
/span><br><span> </span><br><span>     # MSVC and Apple&#39;s LLVM ld do no=
t support --wrap</span><br><span style=3D"color: hsl(0, 100%, 40%);">-    #=
 This test requires cmake &gt;=3D 3=2E18, so check if check_linker_flag is<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-    # available</span>=
<br><span style=3D"color: hsl(0, 100%, 40%);">-    if (COMMAND check_linker=
_flag)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        check_l=
inker_flag(C -Wl,--wrap=3Dparse_line LD_SUPPORTS_WRAP)</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-    endif()</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+    check_linker_flag(C -Wl,--wrap=3Dparse_line LD_SUPPORTS_WRAP)</span=
><br><span>     # Clang-cl (which is also MSVC) is wrongly detected to supp=
ort wrap</span><br><span>     if (NOT MSVC AND &quot;${LD_SUPPORTS_WRAP}&qu=
ot;)</span><br><span>         list(APPEND unit_tests</span><br></pre><p>To =
view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2429?usp=
=3Demail">change 2429</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2429?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: Id6cb6e0d365b3985f6142159b8ebf9bdaafdd408 </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2429 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-=
Owner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan=
 Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; <=
/div>

</body></html>
--ezdki8MrWEQ=--


--===============8800026591714774364==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8800026591714774364==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8800026591714774364==--

