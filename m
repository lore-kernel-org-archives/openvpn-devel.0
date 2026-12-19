Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D376E606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 12:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dVONsReW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fJaoJ/5z;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CS6vzIP/;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gHxXrEny
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PaOi5HtCmNe7dEKKLpeD4oLV373Hl2Y041RTxWJ12I8=; b=dVONsReWWxD2gA6jAjMKT+67VW
	z4rVQBnKRoJdrGNXA1oYFnnwcRh9Mr8eHpAL5HyIDlp0S/Ao3MrflpkJ7YosLy3tP2AWqLz9iVhhr
	XwA9jinNH8lTZQb0mM6ly6cl7YcMA6TrlU0Aoi9eXfoGVcFeRcDafon9Lf5a8dhyvUeA=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xetED-000000007ZO-1fWL;
	Sat, 19 Dec 2026 12:07:57 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xetE2-000000007Z7-2Dmc
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 12:07:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eJgruFJoFq5HSSQY/xrwZ1xsODAbbq7vHx3Pk01x0Tc=; b=fJaoJ/5zbW8a50XOftiPB1pJ4i
 T5TOPhjt4Tl0g9YfUexmEc4htky+6gtBjra+tvCs/HX7I4AN1RjPUW5eEhuxDRZaS1tN6YfG2udIR
 OJV+IKnubygjY5kEUORfpzwITDmjQ4izCl7IyVlM2LOhymAMR+vlu9Rn7DTBBzaDXhOc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eJgruFJoFq5HSSQY/xrwZ1xsODAbbq7vHx3Pk01x0Tc=; b=CS6vzIP/c+G+crnoq7IKLMdC1h
 iW8qZsxHPoQ5bwYYkJ4MZ3QBkNGiqiKv+DTx0x7gBM431PCAwDSzSYcUClbYtOw+sfvUoI8yu8MxI
 tBLADm+zWFuD7CPOuhSbJlJeW3qPf18iN1GqqjqgvXMBxvRMIQb9xGIpxLXhmlzsYDck=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xetDv-000000004dM-24Zt for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 12:07:40 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso26858895e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 04:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797682053; x=1798286853; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=eJgruFJoFq5HSSQY/xrwZ1xsODAbbq7vHx3Pk01x0Tc=;
 b=gHxXrEnyFXB0Aeqp6T38FoysK/Zb3uX/38+ztFHmmcr3hfTa8o/yWsFiqOcbabL9dr
 ciilMyOiL990NAHKW3TRD6FWLKNSoXSyYTc1Cl/siQeKSfipcpuWrU2bSMai26g3yDcT
 Vh3CCD6vbM98MsvDtgglDoCwC9ac7/bIa7/9J6LPshYByryUASc3aQyhBz+CiwQfYacV
 0/6fg3bpOKbSff44VKBXbG5aZ7exRfGXTOPOzb+Qmh2VkqmYtSIBJBZXEG+LFgZiy20n
 6hIDc5eHaDHiADzxtMojLa8OxtAc/FdQ24aPPwYY7alo4Xd2RQ12xaleqBSYroqNLHD0
 tqQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797682053; x=1798286853;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eJgruFJoFq5HSSQY/xrwZ1xsODAbbq7vHx3Pk01x0Tc=;
 b=WTnD0StkYE3i8/5DND1Hw3P7/9A5ZIjfxW62Fj2TH8kMswAlZkDCtRvRe9i0pyazEu
 majhOkRldcLTo+s7HRVs+5ci0zTvjFl/bNNun1ZgA2r6VfIQMsmWKpC49qSJQWt1rN9q
 Fhxux2F9VdzvOO+UP2uiauXZzaV/I8PS+3AJheJXPg6IMTEQn+aRRjMf1zYJHkSVRO9j
 yvFrcIytN4KKdu2GdhzazWF66+f9HA2l7T4Z+/x7GF0hZ3g0fRZmbAKYXRTkvdnWmoep
 WDPvWPLDCgcSKR5xXi6PRiYo0t0CIgbjHxOZr4oKGcxbZG+smworiGLcck/Q03607RlO
 VWQw==
X-Forwarded-Encrypted: i=1;
 AL+hErHAbNoOSdI8T6BPrD9XMJ2VVg3Bzft5y0OTa5dTfEuYB4IePcElZGwoHa9gmbgf16FQtUOqKn9RtTUEdobJ@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFPnaShOS6rU5XIj+IJoCdWOWPaym4hP/k5uSG4uvWxa4CXF7Jn
 vghmS7Woc/rSGdg6z2RNowCW4DlrErOFeSPhN5uQ5ogT4VSAuD5sphtwexYWDIQ85y4IQv7pz/L
 OF29yYPFEGzZx0J1xZV/N+IKQ1yy/MEoh4cKMHtxcr+P/ZkPICbBG7zXPUD7slH9WCXSqSqLjFZ
 brhfAdqA==
X-Gm-Gg: AZFdTZezWfYZaryyMgkFxupiH8abHdndtv+BWnnGszLXPJDqtzQS7zx08Nd+AIZLvNw
 eA/ztumxEjPXOPCv1P0w6FQcDa+rFTbG4/1JY2tAFDv63VPoCKogu5+vxka06ZRYr/v4Vj7CCJS
 taKn0sqHFMt0zWdos/J/+YU9kP2kfnu/Bkfv+J/IbozDxLG1gw309DKnEDz8uVcrl3chHCwA+tv
 pn0nH5PMB46XkYWQuD7WgcPCB6R7PSgr1NtL80K4fKv3Fl/w4n4NX1K0cK+OHQZ+tiHciDRpWFP
 Sq1dpPENuyxFLIGnX5V2L7IlsAnn61HA6wdJy7jYLdAKsT/NmWLrzWudO+O8jJo9sELa/F93fq0
 rLa4w8HZb4XBvr4TEOOxQ5WOxw11uib0tphL5JP09zHCvwAiR5s5CxKjU3HQ1CcRBLbhgpTzLPF
 mYsIB90FKhzD0PYj8N8Sd+XnO3Oxw8r69x0za8+ucX0FdhPbEP0rXz61+4FcziStIfxiF3H0B6b
 G50Dq2wdKY6erHFfuLuEXEFBlo3sM4qDJl8LWVVxjL4C5AmjoI9fPNMbHUh9/j735/WLzFWowtp
 AHL/L7CeAHo3wv851DMP04D18iHlO2f/Zhwy3Nmocs/HqS6TpmKM2o20eG4OVaOWsXmkKWrErVZ
 70YFdNHUoMeTcIqG2wuWgVLoJDFTC/HuKIuN9tmoZubvB1e5i5RYCLJLrcj1o0xtuhqv5udJjBN
 KWsB7abmvXmTglM9aFbHP7ze9k1yI5r3iY41bnNQ==
X-Received: by 2002:a05:600c:1986:b0:4a8:cb23:f71b with SMTP id
 5b1f17b1804b1-4bdb257ef75mr24089265e9.18.1797682052753; 
 Sat, 19 Dec 2026 04:07:32 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419f78sm3383954f8f.31.2026.12.19.04.07.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 04:07:32 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 12:07:31 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: bc4a2af186b41279f04d60b04eed8ccc8626f580
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 12:07:31 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c3841d28f21045366e70f841648ea3978e087674-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xetDv-000000004dM-24Zt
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
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3295995147855625764=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3295995147855625764==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="pe/tYk7Ua7g="; charset=UTF-8

--pe/tYk7Ua7g=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, R=C4=83zv=
an Cojocaru=2E

Hansaem Wi has posted comments on this change by Hansaem Wi=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change=
 subject: Keep credential, key and config file contents out of stdio buffer=
s
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set=
 1:

(1 comment)

Patch Set 2: buffer_read_from_file() now uses platform_op=
en() and read(), like buffer_write_file()=2E get_user_pass_cr() and read_co=
nfig_file() still read through stdio with setvbuf(_IONBF), because they par=
se line by line with fgets() (and check_inline_file_via_fp() for the inline=
 blocks); switching those to read() would mean a new line reader=2E Rerun: =
unit tests (buffer, misc, user_pass, options_parse, ssl, auth_token, tls_cr=
ypt, crypto) pass, --enable-werror clean, and the freed-block scan finds no=
 key file or credential contents from these readers=2E

File src/openvpn/bu=
ffer=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448/comment/5d4a11a6=
_f189a8fb?usp=3Demail :
PS1, Line 1420:     size_t read_size =3D fread(BPTR=
(&ret), 1, size, fp);
> This looks a bit silly=2E [=E2=80=A6]
Done in patch=
 set 2=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2448?usp=3Demail
To unsubscribe, or for help writing mail filters, visit ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comm=
ent
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I69b33f=
b29ea91fa010430de3ae357608fc780ac1
Gerrit-Change-Number: 2448
Gerrit-PatchS=
et: 1
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@g=
reenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=
=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
=
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Atten=
tion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doer=
ing <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Sat, 19 Dec 2026 12:07:3=
1 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: =
Gert Doering <gert@greenie=2Emuc=2Ede>

--pe/tYk7Ua7g=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, R=C4=83zvan Cojocaru=2E <=
/p>
<p>Hansaem Wi has posted comments on this change by Hansaem Wi=2E</p><p=
 class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">P=
atch Set 2: buffer_read_from_file() now uses platform_open() and read(), li=
ke buffer_write_file()=2E get_user_pass_cr() and read_config_file() still r=
ead through stdio with setvbuf(_IONBF), because they parse line by line wit=
h fgets() (and check_inline_file_via_fp() for the inline blocks); switching=
 those to read() would mean a new line reader=2E Rerun: unit tests (buffer,=
 misc, user_pass, options_parse, ssl, auth_token, tls_crypt, crypto) pass, =
--enable-werror clean, and the freed-block scan finds no key file or creden=
tial contents from these readers=2E</p><p><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2448?usp=3Demail">View Change</a></p><p>1 comment:</p>=
<ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding=
: 0;"><p>File src/openvpn/buffer=2Ec:</p><ul style=3D"list-style: none; pad=
ding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-=
bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448/co=
mment/5d4a11a6_f189a8fb?usp=3Demail">Patch Set #1, Line 1420:</a> <code sty=
le=3D"font-family:monospace,monospace">    size_t read_size =3D fread(BPTR(=
&amp;ret), 1, size, fp);</code></p><p><blockquote style=3D"border-left: 1px=
 solid #aaa; margin: 10px 0; padding: 0 10px;">This looks a bit silly=2E [=
=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wr=
ap; word-wrap: break-word;">Done in patch set 2=2E</p></li></ul></li></ul><=
p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448=
?usp=3Demail">change 2448</a>=2E To unsubscribe, or for help writing mail f=
ilters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demai=
l">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailM=
essage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/=
ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2448?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chang=
e"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1 </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2448 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-=
Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gr=
eenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zva=
n Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;gert@greeni=
e=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: S=
at, 19 Dec 2026 12:07:31 +0000 </div>
<div style=3D"display:none"> Gerrit-H=
asComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No <=
/div>
<div style=3D"display:none"> Comment-In-Reply-To: Gert Doering &lt;ge=
rt@greenie=2Emuc=2Ede&gt; </div>

</body></html>
--pe/tYk7Ua7g=--


--===============3295995147855625764==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3295995147855625764==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3295995147855625764==--

