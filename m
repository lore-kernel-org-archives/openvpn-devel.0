Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40AE9606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HIxwo2lb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=XI8rucDN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=H/Xh/ICS;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PRKTCBJ5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=1Y/8bKIoulAQgDpOuJyDIyqqh74D1Kbn1pgXeP73cIc=; b=HIxwo2lbI3IBFN75/1MdS7xfop
	2hZZ/sBj/TexfN4gmELV43zNv7Bt1DcOQcj5VTaDPsC5kd6fG0lCfOJof3oUd6PaC0IIhdsaIeMyA
	zsqLX4E0LimAiqHIl/n+ITDci9sCYoInb8wBr/Q2ZHFI61n+nnA1Kq0SS0Nczu7onpso=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdXjF-000000001bB-0alQ;
	Tue, 15 Dec 2026 18:58:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdXjD-000000001b4-27CL
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 18:58:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NglK6fsZDPD+BHn+MrwwwmmhSxEdbDO7Fw5+6MLDtHI=; b=XI8rucDNbWpaPWIZYEovElzFyF
 InDNec9dHBPZM2rWOnPR+Sjc4pG38cjQMufQ84MLBoybYZYJEhsS3UjIQ2pZ8eNCAxa2qd/OpV/EI
 mHUo4ntU0vVaSaF4aSgJayoR4NXt5Gm+Srlir2LOAXX1n15/ScP3GOAk8LNQMZyFGrBE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=NglK6fsZDPD+BHn+MrwwwmmhSxEdbDO7Fw5+6MLDtHI=; b=H/Xh/ICS5fD6cqIMVF7Oa8CSui
 nk18937StIofhTjroMjG2AGpTQSy0Nt843W6iYkH8pb0qWIfkvlWVhwUccolrcIYwe92eJv6hf3dD
 rlTu9Q96rUoEhFON7nP7i/4C76BWK1kYj6uHlVNI3y8zmzCZ33uac2GuHPB8D+ZuwPpM=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdXjC-000000007uB-3Skl for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 18:58:23 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so880232f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 10:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797361096; x=1797965896; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=NglK6fsZDPD+BHn+MrwwwmmhSxEdbDO7Fw5+6MLDtHI=;
 b=PRKTCBJ5sYAw/9unjhBQnpVYxRqMFQkB8a1jmSFE8NaxQT2BeRKNz+vhcwdtq+/OCp
 DWsJ53jfjFVFYWESgLJGs64N1jTYLA6C9z0VWXqtZrCBJlGu9FAfAYMILsAzxfQQ4YxF
 lwTtTrE6rjvd2iBp5ZuAAK7XSh0YaG/tTVOGgk9gBeF6oI2i44Z0sYt/KLal2NikL9/c
 aLyhK12KW52Z21UYr0dnzzAFV5VXmXa7AC92ewsDEVcg95lO4eEr3lHKv4u2KS/2rvrL
 KjG14j1UwGf0u467jrkR4Q9oiTiBunj/7GlB8OGef18xf9qiJpHzgn90u1F4wdafrjLG
 dIXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797361096; x=1797965896;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NglK6fsZDPD+BHn+MrwwwmmhSxEdbDO7Fw5+6MLDtHI=;
 b=lzkrrFZMi1dlR9AV3LuFenaN/O+miv73OXk08aCijlA1S5/Tjb67xjuoGVCGiBPOWN
 EUrzOLzuh6QNZEvQ1uWyGiu8h9vNg2eUaTcYzpPZsAOveIWfogGPwFuLkfOlhLSZheer
 zXKddb9VWuZgj1vS5u7IcLm6cuHhQ4PIZaGmS85bdAHatcNO5YBN4G66/8ZgCUiWC4Fn
 zwnv7FXAGGLs6ZISY/Xb+fl/ZLTNuPBU6ivd0Q2jYQQnUPbD2eIraSMP1643w//BtXNp
 My9kxpjiRmkNm1+/3fSavh4WnQ66VEcBewgL0xcz4Q6Fxu12uDdFLEqZNzcG3auJqBuo
 DLuA==
X-Gm-Message-State: AB4q+uFK6E7Ji69ec5LBc9E52G7mLFErZ4+tnPa02w47hjiiWp2WxIme
 w66oL9jleORhKUVXiG8ctjNru+y2+2Ku9amrT11yHzqYADYqPJjMCwtHykdPwSiZlELs8SKzaIo
 I4xaaPSPnUgB3165yIJK352ne+6lEnlLWCH1SaCLhuODhmCJz2h5FORAtlZbdktpsP+6s6MJ5G9
 qSqjXaQw==
X-Gm-Gg: AZFdTZc+ksSO5VzU+25w57DXtXJjICENJZUf9J/qFyJrK3AWnWpwG0YDXr7v3/0RNRc
 uYO0tDn3zG9pxvpz/n3JHfI+NIJOED/v20CYK1WB4oBYy2kzab5H4AUHB+VzvqUYTOobAOASQL8
 Qk1Vt3tZwMHDRSv0ABLG1tISM3dfdw79n+KmO9GE/dEbn0guWRrP2SAETATwdKN8QKaQs4xkg9E
 291A75KOjC0X+PZ41Mbve11fGkHwbCvjdMP0sCmvirUfIkFlS/ZLl6Hf694vG36QhMRFp8ObnSY
 gy6bQydu9GCIToF7LnaL3gB8hsHgMHWnU1IZyjgP+WBF3rixo5yZv5mG0B+3cv1OlgGAWJ9LPt+
 Cy9GRDT9AxORvqm+9USNLyZhFtJitOj6Hnw9xCoFgi3rueSYjs0NGxtI1skr95H8321ahq9jHlG
 EoyYYEyIVgXLltDFHWKUNyuBWcqWw6U46b1TbjWbTl/9f+XSWOK8b0YNPtlS+Fda5jazJpkfUaQ
 jUapZFs7v1e5nM8RyjZsCyAxdgeQWWaGiS7BzA1QSu8qgne38FuyPNLbBzDjEbjf83yObJ/uAA/
 Cozy5ssDyHfSOfmcEImfCNyZK2Q/00KX6tvh2JtNmna26iWin7nn1JSdjqFkujAHOcA7MtC/zEg
 x3R/WKAwf67trINpYb9p/nwL3gUNGRTv2cSkR+zyTVZeZumZiV20w+fh4YXqGP1kkqgz4h1fyH4
 y2BKk3F5skbZxjGDv/cSVU6HdLNYANYCZ6/8LRqKUfvHC60daZ+Du/i0ldNZY=
X-Received: by 2002:a05:6000:290f:b0:4ab:f5b0:a7fa with SMTP id
 ffacd0b85a97d-4ea5c7f1de1mr340700f8f.33.1797361096002; 
 Tue, 15 Dec 2026 10:58:16 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c6f2sm246356f8f.27.2026.12.15.10.58.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 10:58:15 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 18:58:15 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ie90e37222792eafdaaa9ecc102af2f18a665ae60
X-Gerrit-Change-Number: 2435
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2435?usp=email>
X-Gerrit-Commit: e35124577f7bd6c834adabead8c7f6d45ad39d1d
References: <gerrit.1797361094000.Ie90e37222792eafdaaa9ecc102af2f18a665ae60@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzYxMDk0MDAwLkllOTBlMzcyMjI3OTJlYWZkYWFhOWVjYzEwMmFmMmYxOGE2NjVhZTYwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <11a7589e8426768a95abcfc68331f34d351e9fbd-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdXjC-000000007uB-3Skl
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
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7647332146670547491=="
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7647332146670547491==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="iya2CQbOd/0="; charset=UTF-8

--iya2CQbOd/0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2435?usp=3Demail

to review the following change=2E
=


Change subject: openvpnmsica: print wide strings with %ls
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

openvpnmsica: print wide str=
ings with %ls

Three error messages passed a wide string to "%s"=2E vsnprin=
tf() then
reads the UTF-16 string as narrow and prints only its first chara=
cter=2E

Change-Id: Ie90e37222792eafdaaa9ecc102af2f18a665ae60
Signed-off-by=
: Razvan Cojocaru <razvanc@mailbox=2Eorg>
---
M src/openvpnmsica/openvpnmsi=
ca=2Ec
1 file changed, 3 insertions(+), 3 deletions(-)



  git pull ssh://=
gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/35/2435/1

diff --git a/s=
rc/openvpnmsica/openvpnmsica=2Ec b/src/openvpnmsica/openvpnmsica=2Ec
index =
0ae8992=2E=2E78f68a5 100644
--- a/src/openvpnmsica/openvpnmsica=2Ec
+++ b/s=
rc/openvpnmsica/openvpnmsica=2Ec
@@ -290,7 +290,7 @@
     {
         SetLas=
tError(uiResult); /* MSDN does not mention MsiSetProperty() to set GetLastE=
rror()=2E But
                                    we do have an error code=
=2E Set last error manually=2E */
-        msg(M_NONFATAL | M_ERRNO, "%s: M=
siSetProperty(\"%s\") failed", __FUNCTION__,
+        msg(M_NONFATAL | M_ER=
RNO, "%s: MsiSetProperty(\"%ls\") failed", __FUNCTION__,
             szAda=
ptersPropertyName);
         goto cleanup_szAdaptersActive;
     }
@@ -300,=
7 +300,7 @@
         /* MSDN does not mention MsiSetProperty() to set GetLa=
stError()=2E But
          * we do have an error code=2E Set last error man=
ually=2E */
         SetLastError(uiResult);
-        msg(M_NONFATAL | M_ER=
RNO, "%s: MsiSetProperty(\"%s\") failed", __FUNCTION__,
+        msg(M_NONF=
ATAL | M_ERRNO, "%s: MsiSetProperty(\"%ls\") failed", __FUNCTION__,
       =
      szActiveAdaptersPropertyName);
         goto cleanup_szAdaptersActive=
;
     }
@@ -437,7 +437,7 @@
     if (!ShellExecuteEx(&sei))
     {
       =
  uiResult =3D GetLastError();
-        msg(M_NONFATAL | M_ERRNO, "%s: Shel=
lExecuteEx(%s) failed", __FUNCTION__, szPath);
+        msg(M_NONFATAL | M_=
ERRNO, "%s: ShellExecuteEx(\"%ls\") failed", __FUNCTION__, szPath);
       =
  goto cleanup_malloc_szPath;
     }
 

-- 
To view, visit https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2435?usp=3Demail
To unsubscribe, or for help w=
riting mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail

Gerrit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: m=
aster
Gerrit-Change-Id: Ie90e37222792eafdaaa9ecc102af2f18a665ae60
Gerrit-Ch=
ange-Number: 2435
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <ra=
zvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2E=
org>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Ger=
rit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--iya2CQbOd/0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2435?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">openvpnmsica: print wide strings with %ls<br><br>Three =
error messages passed a wide string to &quot;%s&quot;=2E vsnprintf() then<b=
r>reads the UTF-16 string as narrow and prints only its first character=2E<=
br><br>Change-Id: Ie90e37222792eafdaaa9ecc102af2f18a665ae60<br>Signed-off-b=
y: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/openvpnmsi=
ca/openvpnmsica=2Ec<br>1 file changed, 3 insertions(+), 3 deletions(-)<br><=
br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospace; w=
hite-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn =
refs/changes/35/2435/1</pre><pre style=3D"font-family: monospace,monospace;=
 white-space: pre-wrap;"><span>diff --git a/src/openvpnmsica/openvpnmsica=
=2Ec b/src/openvpnmsica/openvpnmsica=2Ec</span><br><span>index 0ae8992=2E=
=2E78f68a5 100644</span><br><span>--- a/src/openvpnmsica/openvpnmsica=2Ec</=
span><br><span>+++ b/src/openvpnmsica/openvpnmsica=2Ec</span><br><span>@@ -=
290,7 +290,7 @@</span><br><span>     {</span><br><span>         SetLastErro=
r(uiResult); /* MSDN does not mention MsiSetProperty() to set GetLastError(=
)=2E But</span><br><span>                                    we do have an =
error code=2E Set last error manually=2E */</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-        msg(M_NONFATAL | M_ERRNO, &quot;%s: MsiSetPro=
perty(\&quot;%s\&quot;) failed&quot;, __FUNCTION__,</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        msg(M_NONFATAL | M_ERRNO, &quot;%=
s: MsiSetProperty(\&quot;%ls\&quot;) failed&quot;, __FUNCTION__,</span><br>=
<span>             szAdaptersPropertyName);</span><br><span>         goto c=
leanup_szAdaptersActive;</span><br><span>     }</span><br><span>@@ -300,7 +=
300,7 @@</span><br><span>         /* MSDN does not mention MsiSetProperty()=
 to set GetLastError()=2E But</span><br><span>          * we do have an err=
or code=2E Set last error manually=2E */</span><br><span>         SetLastEr=
ror(uiResult);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
 msg(M_NONFATAL | M_ERRNO, &quot;%s: MsiSetProperty(\&quot;%s\&quot;) faile=
d&quot;, __FUNCTION__,</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        msg(M_NONFATAL | M_ERRNO, &quot;%s: MsiSetProperty(\&quot;%ls\&q=
uot;) failed&quot;, __FUNCTION__,</span><br><span>             szActiveAdap=
tersPropertyName);</span><br><span>         goto cleanup_szAdaptersActive;<=
/span><br><span>     }</span><br><span>@@ -437,7 +437,7 @@</span><br><span>=
     if (!ShellExecuteEx(&amp;sei))</span><br><span>     {</span><br><span>=
         uiResult =3D GetLastError();</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-        msg(M_NONFATAL | M_ERRNO, &quot;%s: ShellExecuteEx(=
%s) failed&quot;, __FUNCTION__, szPath);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        msg(M_NONFATAL | M_ERRNO, &quot;%s: ShellExecu=
teEx(\&quot;%ls\&quot;) failed&quot;, __FUNCTION__, szPath);</span><br><spa=
n>         goto cleanup_malloc_szPath;</span><br><span>     }</span><br></p=
re><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2435?usp=3Demail">change 2435</a>=2E To unsubscribe, or for help writing ma=
il filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3D=
email">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Em=
ailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2E=
org/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2435?usp=3Demail"/><meta itemprop=3D"name" content=3D"View C=
hange"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newc=
hange </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<d=
iv style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Id: Ie90e37222792eafdaaa9ecc102af2f18a665ae60 </div=
>
<div style=3D"display:none"> Gerrit-Change-Number: 2435 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> G=
errit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel=
 &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>

</body></html>
--iya2CQbOd/0=--


--===============7647332146670547491==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7647332146670547491==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7647332146670547491==--

