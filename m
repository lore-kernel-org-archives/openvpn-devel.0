Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D63606A32E
	for <openvpn-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=C85YcGXv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=W9K/bzKw;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iUnOn6Yy;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XP4Qe445
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HjndwAF3kmwK+bXmSGhgy7m7lBoGMednRcNn3HPBTRs=; b=C85YcGXv/n3luqSi3KIFte3+pj
	oz+YQp2w8aKJ7Azs2ej9Z0BWkbOiKyxRcIsZ1xXaPj+Gf6MCMyXyX8rIQ2oHwT0eClGvVmIL/HVRo
	qnuQMEdZIGhSTimIzwbRnoCBipERRsV3Ou+lxl8gYst8P2dooIqRUjuyjDXfSeT4VS+g=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xecXy-000000004co-1PFN;
	Fri, 18 Dec 2026 18:19:14 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xecXw-000000004ci-3m5C
 for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 18:19:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1E3j5E/iiw7saCYwdrtudIU6o2sCQIuwfhuIA/H2fmY=; b=W9K/bzKwVG3JpRUx4C/ySXnbiE
 iDmZjqW6OEa2kOBz75CzMUZBOx7fjcoM0I/G0+CecBISF07jJuBb6TNLkJyNoeyoNf06QbQKm95v7
 0Rsq43UXRD96Yz2fOMZ/IP+aMlPi2qcL0NTSl/P8rtVjWw9FgPrRZEbs0cHndVxxWXpg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1E3j5E/iiw7saCYwdrtudIU6o2sCQIuwfhuIA/H2fmY=; b=iUnOn6YylkUq0PysSeuMLsPGXC
 DsXW8phD7Ih91uJQFjdug6M8xhWucFE6E0LqzehjqE6WPk+Itlde7vormgtuDX1Ss5qa7tfpOVcsg
 vRWwCUZ1hA2aiVnTP8T5/2H0wDFhWGJ06Q15AJbQtoonDAxAYztZVjZIcSSCnWIHLwYs=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xecXv-000000005kk-0AGW for openvpn-devel@lists.sourceforge.net;
 Fri, 18 Dec 2026 18:19:12 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4ec2f1f8ebcso1472568f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 18 Dec 2026 10:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797617944; x=1798222744; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1E3j5E/iiw7saCYwdrtudIU6o2sCQIuwfhuIA/H2fmY=;
 b=XP4Qe445ori8ngTIVpytBjYZXsVeGt6oVgmH0mGhGt38iGROh26Vm7XAK6nRoBRm2G
 SOvqbbX2kticyZO92oYP4HAZt15N3A1zudBf2SaZlXwGGkZO8PTddpxHQ9fMycyIeJyt
 svf5LJPTaYndKkKdEZHtc0s4s9Ra1B+Q79n0uXuV2+Fl7Ppr9OHWv411jeUPGyvzK+Dk
 Dtb6vFHQurtwNxLfsGYVQUjwkGl+0U6S/q6cYD/Y6aQjhaXaoo5nLeVRXjqWSVaHG08O
 8LqVwSe6bKYJ04wyiF4i3yIoTD8KQjfa5QZapWuW8AqnzMP8yMIytqzkH5xwLGzM9qcR
 epjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797617944; x=1798222744;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1E3j5E/iiw7saCYwdrtudIU6o2sCQIuwfhuIA/H2fmY=;
 b=qkn7Uw2ZfAMEoxtjEYje04I/qbhyisEVkXRtEKUgVBcyJSfwQyuaZcb6LxvwXain5u
 TT9BRVDFUlnUD8Ge/73wiCxuBaKChYPYlOg+szSXk0C+vSDLMH03fA0Cj9Z+eYBB6Bmn
 QVnMVC00tsqILZ5MYtNVPUosX/UF4gQ6fIUSvWSyWsg1iQbrBrq56S6iUCb43mQLzjh+
 Csbv2JOwdmLsYkdjaYMlfsRAsP9j97QqscrDnRKeJ26BYzZiFqfd+pFrI4ktUl925wb9
 XL5q7Yrn6QQ4ai4EITipVMQ3x+zB9ykIeHKI59BlEXS/nISRsuMhkYSbZIUcD5TjMUDE
 f3gA==
X-Gm-Message-State: AB4q+uFnxzCfnSSl9KsJDetEkVyyflRHDvjvI5UaGZZOjL4bUXHiiGZd
 z4QJOSqbXadh8zGWW4gEJWt8ISxTW+ECVwh1QUbboXCfASD/92LFMWewyfmH4yJAXR7ExN80IXs
 rCdSZW6IDwrnI6iRarlbp3zYMCKb7RWRfpVE4UsLoL/ITiOQE5lY0WM/dVbY3QesenxWq
X-Gm-Gg: AZFdTZfI9ip2UQJHxlMxfgC2lnGST5OQtUgVw0XDImXPPEey3R8CmekTFT+XZHiw9Dd
 2BXQAmSWmBX1MC2/e4kr1HcPp/fTwh1Zp2iSHEkkhUZ6xm+Kvb380zTEPEIF8LU6S62VG9NoG5w
 t5u0e09v/4Z2lD3EF3C/+4zYW4YPxS+LSX3a8JnIxYOFpwQ29jRr8PtV6BJpBq+6HARdZTwxwrD
 TYNf6BvNQD7L4JWaRTsPKLpuaWGzfMmA+q43X7c4REtvuI7ZuEAk61XzO+XaRwWkLzfPuBqoZhF
 CyupR8+IZqgmvWlKPCGDdrtMDOaE/DAc82XEH+Z6SlgqycqaYvzRE2Ta2AtO3B/fJmAI6CW3JqV
 CFyJdkta7tAwM0v4YUVxD3dYpsO+ZJR4y/YYhicvyp/ONz4vTohZsRVY0kBCYkhWedrmwTXcGfC
 aZl+cyfhRzFtGyXC1cBWPGHCWp6S+OvST9v0TmOJTkzir2SD+a8N2y30Z+YBgRGYYJjTazWqF/M
 WuSnYGBNyVgVtuId4qN651q+dAhfQv2YPfFRGRUUsaf1RKV1JdJB0FHXeYsIO/yd6nG8BwybYKs
 2AA9BdK//QJfKkVhJcXrVNtvO7Be/Ix90vcCtsR9NQ/YHi9GrgJblO3OZwLtxdjmv7WhIbHIRNK
 JzRUFVJtLFcF5WHL4Q0LC9mzg35m97MYsvuakoAw2dsbRTF4QHxC3cndmYjoxD/c33PB/m9Ya7B
 m1wytPGELoWZlqYnYDftUatDAoD1KIOPIIlnc8j+Oe93X3GTDwf2nQ5qc1Z0c=
X-Received: by 2002:a05:600c:4688:b0:4bd:993b:bc0d with SMTP id
 5b1f17b1804b1-4bda5f831demr59635155e9.35.1797617944217; 
 Fri, 18 Dec 2026 10:19:04 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2b75d5sm10263885e9.9.2026.12.18.10.19.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:19:03 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 18 Dec 2026 18:19:03 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Lev Stipakov <lstipakov@gmail.com>, Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ie90e37222792eafdaaa9ecc102af2f18a665ae60
X-Gerrit-Change-Number: 2435
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2435?usp=email>
X-Gerrit-Commit: 5726a2958d1d9bb27c8b5f38298a67e0da577c97
In-Reply-To: <gerrit.1797361094000.Ie90e37222792eafdaaa9ecc102af2f18a665ae60@gerrit.openvpn.net>
References: <gerrit.1797361094000.Ie90e37222792eafdaaa9ecc102af2f18a665ae60@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzYxMDk0MDAwLkllOTBlMzcyMjI3OTJlYWZkYWFhOWVjYzEwMmFmMmYxOGE2NjVhZTYwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <49393b8c6e02fb4a6394249ad1edd47fdba77f4c-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xecXv-000000005kk-0AGW
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: openvpnmsica: print
 wide strings with %ls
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
 openvpn-devel@lists.sourceforge.net, lstipakov@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3261091310197923258=="
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3261091310197923258==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qrM3uBMpm6w="; charset=UTF-8

--qrM3uBMpm6w=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2435?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Lev Stipakov


Change subject: openvpnmsica: print wide =
strings with %ls
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E

openvpnmsica: print wide strings with %ls

Three error messages passed=
 a wide string to "%s"=2E vsnprintf() then
reads the UTF-16 string as narro=
w and prints only its first character=2E

Change-Id: Ie90e37222792eafdaaa9e=
cc102af2f18a665ae60
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
=
Acked-by: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit URL: https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2435
Message-Id: <20261218143820=2E28729-1-ger=
t@greenie=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/202612=
18143820=2E28729-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <ger=
t@greenie=2Emuc=2Ede>
---
M src/openvpnmsica/openvpnmsica=2Ec
1 file change=
d, 3 insertions(+), 3 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Ene=
t:29418/openvpn refs/changes/35/2435/2

diff --git a/src/openvpnmsica/openv=
pnmsica=2Ec b/src/openvpnmsica/openvpnmsica=2Ec
index 0ae8992=2E=2E78f68a5 =
100644
--- a/src/openvpnmsica/openvpnmsica=2Ec
+++ b/src/openvpnmsica/openv=
pnmsica=2Ec
@@ -290,7 +290,7 @@
     {
         SetLastError(uiResult); /* =
MSDN does not mention MsiSetProperty() to set GetLastError()=2E But
       =
                             we do have an error code=2E Set last error man=
ually=2E */
-        msg(M_NONFATAL | M_ERRNO, "%s: MsiSetProperty(\"%s\") =
failed", __FUNCTION__,
+        msg(M_NONFATAL | M_ERRNO, "%s: MsiSetProper=
ty(\"%ls\") failed", __FUNCTION__,
             szAdaptersPropertyName);
  =
       goto cleanup_szAdaptersActive;
     }
@@ -300,7 +300,7 @@
         /=
* MSDN does not mention MsiSetProperty() to set GetLastError()=2E But
     =
     * we do have an error code=2E Set last error manually=2E */
         S=
etLastError(uiResult);
-        msg(M_NONFATAL | M_ERRNO, "%s: MsiSetProper=
ty(\"%s\") failed", __FUNCTION__,
+        msg(M_NONFATAL | M_ERRNO, "%s: M=
siSetProperty(\"%ls\") failed", __FUNCTION__,
             szActiveAdapters=
PropertyName);
         goto cleanup_szAdaptersActive;
     }
@@ -437,7 +43=
7,7 @@
     if (!ShellExecuteEx(&sei))
     {
         uiResult =3D GetLast=
Error();
-        msg(M_NONFATAL | M_ERRNO, "%s: ShellExecuteEx(%s) failed"=
, __FUNCTION__, szPath);
+        msg(M_NONFATAL | M_ERRNO, "%s: ShellExecu=
teEx(\"%ls\") failed", __FUNCTION__, szPath);
         goto cleanup_malloc_=
szPath;
     }
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2435?usp=3Demail
To unsubscribe, or for help writing mail filters, vis=
it https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType:=
 newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: Ie90e37222792eafdaaa9ecc102af2f18a665ae60
Gerrit-Change-Number: 2435
Gerr=
it-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
G=
errit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: =
Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-deve=
l@lists=2Esourceforge=2Enet>

--qrM3uBMpm6w=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2435?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Lev Stipakov</p><pre class=3D"blo=
cks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">ope=
nvpnmsica: print wide strings with %ls<br><br>Three error messages passed a=
 wide string to &quot;%s&quot;=2E vsnprintf() then<br>reads the UTF-16 stri=
ng as narrow and prints only its first character=2E<br><br>Change-Id: Ie90e=
37222792eafdaaa9ecc102af2f18a665ae60<br>Signed-off-by: Razvan Cojocaru &lt;=
razvanc@mailbox=2Eorg&gt;<br>Acked-by: Lev Stipakov &lt;lstipakov@gmail=2Ec=
om&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2435<br>Me=
ssage-Id: &lt;20261218143820=2E28729-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: =
https://lore=2Ekernel=2Eorg/openvpn-devel/20261218143820=2E28729-1-gert@gre=
enie=2Emuc=2Ede<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&=
gt;<br>---<br>M src/openvpnmsica/openvpnmsica=2Ec<br>1 file changed, 3 inse=
rtions(+), 3 deletions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-=
family: monospace,monospace; white-space: pre-wrap;">git pull ssh://gerrit=
=2Eopenvpn=2Enet:29418/openvpn refs/changes/35/2435/2</pre><pre style=3D"fo=
nt-family: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/=
src/openvpnmsica/openvpnmsica=2Ec b/src/openvpnmsica/openvpnmsica=2Ec</span=
><br><span>index 0ae8992=2E=2E78f68a5 100644</span><br><span>--- a/src/open=
vpnmsica/openvpnmsica=2Ec</span><br><span>+++ b/src/openvpnmsica/openvpnmsi=
ca=2Ec</span><br><span>@@ -290,7 +290,7 @@</span><br><span>     {</span><br=
><span>         SetLastError(uiResult); /* MSDN does not mention MsiSetProp=
erty() to set GetLastError()=2E But</span><br><span>                       =
             we do have an error code=2E Set last error manually=2E */</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-        msg(M_NONFATAL | M=
_ERRNO, &quot;%s: MsiSetProperty(\&quot;%s\&quot;) failed&quot;, __FUNCTION=
__,</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_NO=
NFATAL | M_ERRNO, &quot;%s: MsiSetProperty(\&quot;%ls\&quot;) failed&quot;,=
 __FUNCTION__,</span><br><span>             szAdaptersPropertyName);</span>=
<br><span>         goto cleanup_szAdaptersActive;</span><br><span>     }</s=
pan><br><span>@@ -300,7 +300,7 @@</span><br><span>         /* MSDN does not=
 mention MsiSetProperty() to set GetLastError()=2E But</span><br><span>    =
      * we do have an error code=2E Set last error manually=2E */</span><br=
><span>         SetLastError(uiResult);</span><br><span style=3D"color: hsl=
(0, 100%, 40%);">-        msg(M_NONFATAL | M_ERRNO, &quot;%s: MsiSetPropert=
y(\&quot;%s\&quot;) failed&quot;, __FUNCTION__,</span><br><span style=3D"co=
lor: hsl(120, 100%, 40%);">+        msg(M_NONFATAL | M_ERRNO, &quot;%s: Msi=
SetProperty(\&quot;%ls\&quot;) failed&quot;, __FUNCTION__,</span><br><span>=
             szActiveAdaptersPropertyName);</span><br><span>         goto c=
leanup_szAdaptersActive;</span><br><span>     }</span><br><span>@@ -437,7 +=
437,7 @@</span><br><span>     if (!ShellExecuteEx(&amp;sei))</span><br><spa=
n>     {</span><br><span>         uiResult =3D GetLastError();</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        msg(M_NONFATAL | M_ERRNO, =
&quot;%s: ShellExecuteEx(%s) failed&quot;, __FUNCTION__, szPath);</span><br=
><span style=3D"color: hsl(120, 100%, 40%);">+        msg(M_NONFATAL | M_ER=
RNO, &quot;%s: ShellExecuteEx(\&quot;%ls\&quot;) failed&quot;, __FUNCTION__=
, szPath);</span><br><span>         goto cleanup_malloc_szPath;</span><br><=
span>     }</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2435?usp=3Demail">change 2435</a>=2E To unsubscrib=
e, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2435?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: Ie90e37222792eafda=
aa9ecc102af2f18a665ae60 </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2435 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<=
div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@=
mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>

</body></html>
--qrM3uBMpm6w=--


--===============3261091310197923258==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3261091310197923258==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3261091310197923258==--

