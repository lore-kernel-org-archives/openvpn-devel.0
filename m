Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DF6606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 12:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZHNy88Qt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MAJ/BRTI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Bma88JMD;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=U9zChXFb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/16rN+apTXNek/Mzq+usqf+DoDEOw7sAqgbZ2XWFmJg=; b=ZHNy88QtzqGnMd3T3y5GhjeXfO
	EtPI2Vt31jkGMyM7VIDD0i7rJEEuhzPxbSq+s3DTV0S3dXxeJSjFEUjvIx+Jb8iUSlpyvO+sCJxnT
	VEdf2perr+AtMJbZp2h9OKB6Nz3KQYgIVMZ1cerYs0eiB8+F8plQjHNhWT+/91UGKXRA=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xetvm-000000002Dw-3Q7T;
	Sat, 19 Dec 2026 12:52:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xetvm-000000002Dp-0YR6
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 12:52:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6nEIl2zHCQ0V2cP5cblgpmuEL7m4/FoPl6BhMHGIAMU=; b=MAJ/BRTIDemT+jMnMqIGHE50iV
 RsuIB5/AKagau7kfTsRuAXUQ4nOb6knMMt7fg0PpOEjJF5PBZGj8E2oxSszj6FHoaLD0bBTsz7+hZ
 DJHR3pElCuikVkizQGTZErPIg0+044p9yUIw2Tn26Yr7ZVyK3DuOqOS4f6aoB12NrEjs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6nEIl2zHCQ0V2cP5cblgpmuEL7m4/FoPl6BhMHGIAMU=; b=Bma88JMDP52BH3y19LX/i2v98Y
 E1cjqy/5FUzpAUS8vMsYzRbgJTylq2vYWz1Tro9zwi7rrJozT6Txyn3lrAdO1AYH4dE/gl+pE2uP4
 o6gji0oNQL8sSCl2/Jk3WSNkNuWsPyr7t4p50oQOo89np3j92/nOrHgYDiujgu9gg52c=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xetvl-000000005Qd-1iJR for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 12:52:57 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so24561635e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 04:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797684771; x=1798289571; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6nEIl2zHCQ0V2cP5cblgpmuEL7m4/FoPl6BhMHGIAMU=;
 b=U9zChXFbro55tstlL8moBnWhdYhEauLFrduCXQ60mmcAY9Gbx4Hpv3x4aOUeaPGsGH
 6Z44LEDs5fOujxl0RN9OccJ4liVgZdm5j2xGvUWoyMozcySh8IMA9I15SdtdoeqTYNTW
 h3HeUxuUmtHPkASW2tR0iwWNcK7Y42J2hL7O0oONpOuYsSNGjwWg5e+ihXasdWZl+fT5
 hDu6afTmakJ+QMcYkCfa78dokXlv2w5yfM+QyG5sXP7QFKP+k5fNdnFgQ73otF+IeYSm
 mX+5wAZtYQ5yatMAca3eYtrQy1/tJgnzsdXtxIWiha7i3qjUC6zq5Nd4+DJrtWD/fvDx
 3kiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797684771; x=1798289571;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=6nEIl2zHCQ0V2cP5cblgpmuEL7m4/FoPl6BhMHGIAMU=;
 b=rhnlHs9lRdbPr4v41dAqIpZ0VxlbJJaHPKYgl6BjhMPLZ8uQMG+lWWXRHnXhW2EUV4
 c7Fu2TdpZPSCa+HnQVa+NdhmYsazTqhM5u3Zuun3yjQ/ZINCohnKEqWnl4OQY7HpbcQC
 bH/voniyMsOlqVxOkZJM+xR7pBnbR+IG30W0f3O/1JtbxHtgfBgVRGPLBBKyoylsikF/
 KdFpwO9NABTvNNBGNWyaAQAXreeAxvc2WQt9bgx87gLCpYdB5cMnmtMu7IN7IBbjs2w8
 2MVFb5iJisYxBp7HXMc1+XZZXRikCorQl8s0DbVrRdIgj6b19/IBoV8ZT6qKdWcapiu/
 iY5w==
X-Forwarded-Encrypted: i=1;
 AL+hErFsCawZ5ryfyeRzC5kkqP4M3/bxdMtyEBL1BLxKUSoJGSfS2XuGINVkqWSjYXKEhEspF5HvhwwL9kECK/k3@lists.sourceforge.net
X-Gm-Message-State: AB4q+uF1etMNOWZB8lDS2gCzO+Gc9aMB48yduUietGRKt6j63jvreBf9
 owejdKQDBLdM3qgOd7E396ZL/A07BjahYzCxnKjaWQjJIDDNQPXWPffYNKHMal3D6UPzs+JODEM
 93qFhxL04H7Yic+yX0sbPrrEI8KaMYhfIo4Z76QKXXCszVmWpe+BQGduIcWMel48PQMDJ6vTzVu
 WWaoXFPQ==
X-Gm-Gg: AZFdTZcZvAfKVe9Y3aNKqmbYeE231iMCXNnOIORB2J+bUyZ7z/u9HucZBRpxOGZHR7p
 S6Tq0fS8TkeA6WUOR2aHhR1I5cYGsmxxmRGjWBMrdMcn32Mkg71WnhM8Jpt3NcTFgfIS6xC7NSW
 aO8v/A1rUpMMGpGEAtbWm9tcdYp9TLTyCZKOROt0g1sOHN+ANEiMiFjS2rjeZslAKSAPkvagRSO
 XP21s0Kpy/X/MwxT/Ljvqde3sJDeTNdvtHEvx1b/41eCLYwJearJeXdUbMJPTnI0hBBfxxyzGLm
 DGNG58+Y/+/o2gx9j2/mwEplE7FwJD1xzsQw0JH1tEiAs/LmRU8qSqcXMNuxbx06GKuDpuSiEm6
 9GdPfNBlCB1sQrJpy9jpCa2e242BwWFeN/c3QAUwlKi1c3+sok7zAavcJI+WVt+OG2HR56X1anj
 L5QRx88KeeLUKp22k8e6wyotnMRrW8WHH4ykgyvfOli1VG+DtLQco7u6NC7JVPQAf+qCYMMezv2
 d9oiqaOV8gW59IWCYZ7A9lPQFk+067ZHDnngNnGS0HyPzUP1l/Za5MYlU70pRCs/xGnwL8f428w
 bKh5lm9/fKbJSPEXD8rfxglLJruAUxNi0bm6XddGAERJrJF2xl5DRUJBXX8eS99SH93GTWOZ0oW
 FwW1wt0hUFtui6ElpqtftpB8XVHRmBBbs4xHK1dzsqQepYkwXsw+LxrxYm5+L3gPC64JBPBausw
 JHNZnxCc38J8qB9o9ntmnmNgiPidzjAAbKMFPtOw==
X-Received: by 2002:a05:600c:c165:b0:4bd:8248:bb01 with SMTP id
 5b1f17b1804b1-4bdb2568101mr24206305e9.20.1797684770636; 
 Sat, 19 Dec 2026 04:52:50 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4aee05fsm81591335e9.4.2026.12.19.04.52.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 04:52:50 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 12:52:49 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: 65e5a79ef0ed9c6659a25b91310e75359f681360
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 12:52:49 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <866c818b0be3e5df6530a6998c48865a453c9391-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xetvl-000000005Qd-1iJR
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Keep credential,
 key and config file contents out of stdio buffers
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
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3685571370667089542=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3685571370667089542==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="JSNELry337Y="; charset=UTF-8

--JSNELry337Y=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

Gert Doe=
ring has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change subject: Keep crede=
ntial, key and config file contents out of stdio buffers
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 comment)

Pat=
chset:

PS2: 
> This looks correct, but on deeper digging it's not accurate=
 that  unbuffered reads only affect "smal [=E2=80=A6]
this sounds like a go=
od idea - I was worried about `read_config_file()` as well, and decided to =
not complain about it ("startup only"), but forgot `ccd`=2E



-- 
To view,=
 visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail
To unsub=
scribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openv=
pn
Gerrit-Branch: master
Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae35760=
8fc780ac1
Gerrit-Change-Number: 2448
Gerrit-PatchSet: 2
Gerrit-Owner: Hansa=
em Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit=
-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-=
devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Hansaem W=
i <hansaemw@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc25=
49=2Eorg>
Gerrit-Comment-Date: Sat, 19 Dec 2026 12:52:49 +0000
Gerrit-HasCo=
mments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: R=C4=83zvan Cojocaru=
 <razvanc@mailbox=2Eorg>

--JSNELry337Y=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>Gert Doering has =
posted comments on this change by Hansaem Wi=2E</p><p><a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">View Change</a></p><p>1 =
comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin=
: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0=
;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom:=
 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?tab=3Dcom=
ments&amp;usp=3Demail">Patch Set #2:</a> </p><p><blockquote style=3D"border=
-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">This looks correct=
, but on deeper digging it&#39;s not accurate that  unbuffered reads only a=
ffect &quot;smal [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"w=
hite-space: pre-wrap; word-wrap: break-word;">this sounds like a good idea =
- I was worried about `read_config_file()` as well, and decided to not comp=
lain about it (&quot;startup only&quot;), but forgot `ccd`=2E</p></li></ul>=
</li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2448?usp=3Demail">change 2448</a>=2E To unsubscribe, or for help wri=
ting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings=
?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2448?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780=
ac1 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2448 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc25=
49=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doer=
ing &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Comment-Date: Sat, 19 Dec 2026 12:52=
:49 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div=
>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"d=
isplay:none"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt; </div>

</body></html>
--JSNELry337Y=--


--===============3685571370667089542==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3685571370667089542==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3685571370667089542==--

