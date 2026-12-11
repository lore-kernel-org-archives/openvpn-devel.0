Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE87606A31D
	for <openvpn-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PWGSMuhU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=IwYLnXMM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=cJikFqFx;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=d89sTKMb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A9oJ8CqE2jRK8HUgAfJTfQnIIF/s6a789uy9mJx/3YI=; b=PWGSMuhUUO8QmWZ10d8XPzb0Om
	oVqs7hOaAks8DQTJganLKf3Hnb8NQHkD+8rGhO+VJKf9yqwbij90NN9IKSdMKZ+GNZofLqIJMll/y
	a1e9Vxqn6tT/snlRBqR8lmlomfAwgCSf4fKSXLdj8ZE2cxkUXQwnBNfyvbcA5rEeB8DU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xc0ml-000000007wx-3CYz;
	Fri, 11 Dec 2026 13:35:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xc0mL-000000007wL-2A7P
 for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 13:35:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=S8cwLDXddce48keodPWWjoM2Gcj5N8SI+OvNJ04t5Wk=; b=IwYLnXMMe0XUFrRMDzVe48909w
 COYpyxjPZm6AgTYtwquX+8lR2Nt3PAnvvgmafSWiA6qAFiBV/yONTsn7CzaEPRNgNn+UlCsnAY2Jz
 xQo5xwz3FBCHX1LQhxUejng4woWg/FgwY0gZc7+LBT+lsd24xCviSlcetUZAcSSoy+PE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=S8cwLDXddce48keodPWWjoM2Gcj5N8SI+OvNJ04t5Wk=; b=cJikFqFx740vbtkpF0lI47kteU
 Q6cX+w/vl1ReTXvVCxTHFW6MaJBie7nwOhwLePutlkn967lfqM92WKFRyvNmSvcNNuEZeb7pfNPuE
 4R2ZtX6ERxsGlmHnETmsXsN6QOsRxkTrpn2ILiMxxMvls6GD8tN9WQSQLAol+Q6j5KeA=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc0m8-000000008FF-1o4r for openvpn-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 13:35:05 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so743494f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 05:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796996098; x=1797600898; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=S8cwLDXddce48keodPWWjoM2Gcj5N8SI+OvNJ04t5Wk=;
 b=d89sTKMbVTuotQQ35d+PFi0RKmUct2aeEYtUL2BpKqFIAldCvTBpGjxIrePkZsZGw4
 cFEzF5EIrxEX9Lm0cbSlvWueDeCnA9lhM+b2SdFPKE9zyPxB7S/m1iP+EJC3jTIvdrrp
 RxVFhMbYAVkgzoBYQ2zIWbgK7rIMQ3GdnHT3sUFiNUDTdj2dUoiln4uJ3bE007ylrk+e
 LVCD+814Dxu93DaIMiJaQagRk5vAE+f1AY+HNYBVIMh9JesdKhMwzix0dJwqKzYHZ5KT
 Mj4/R/hDX0nsL49VeDC2n9HgWCltgwYWmK8bMqr6InWXIEHGdHJjlTvuGI/IMIWNiDH6
 /JeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996098; x=1797600898;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=S8cwLDXddce48keodPWWjoM2Gcj5N8SI+OvNJ04t5Wk=;
 b=tScSODH3oB84lw7SEt3w4xAoxIbVsIsbePdyeXmqqmQEIlQybgMdt2ATIUtdARxJ4h
 iewuo/wkr8zVNqrqpF1bE3bj7KgdhyZXNbA5Ob+vJiou/glE/d3DeQ+EJsT3zbnDAknD
 MHDax3nahmPmOxTbu3to9BDLcsZg0shhteSZQbxJ5wIElqz7YouRGJEqXaJ0ExOiTBNu
 Ykv60ME6FBNE1IIvG4KeqVzhY0d14FO7iUO2ZW02TncUqh7EDyQaebatSnJZ+989TBVE
 t50TRCx2You1ik13RGNb/Cx41gs4wPNCLw5mA6T3GGoQARZbIhquGe2UKpFzQny+J67R
 51rg==
X-Forwarded-Encrypted: i=1;
 AL+hErHvTbjxcflweZtNlis1pmuMB/VfUwN639HeBJLnvQE11H4j4zMyXKWh+q/18OuONyZsYYlZTIVtu4AOapM4@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFGGY6O/HOwlV608cpH2alUjEKJFzYIKGg/v87ZjkZvWIQuv9KE
 3L/RL+xXjxN3D6MXO6c2QYdCOJ2f9n999DiPqw1JMrhwGfC3JeLhNPYeIENGBcm0KpOuZWVquzd
 /wsG/fgg1OmyS7Ee/BXo15k9RBRWwe3DsLTXQSAPsBTJKxqGF0CvzA8/TL5romfo+ypjl
X-Gm-Gg: AZFdTZfRZQqCs4QwnM/RLw+BTsg/191eF5m9bL2YSEAKccHxoQvbac5tygkPt4oyiH0
 QcAqF58cFkT/f51rDShYLsDsXN/55s9B6nh4RVT2ghHbY4fUaN4TK6nyf4hHpmOEhnoXjLrYIU4
 Q/t17NsYVWGAaHh1F89Cm8X6ZZcyM+pGQbPcEFAJcqre4Bo8xpi80ChhHa9QaVMjRWAw8C0K+Cc
 coq4YD3vzENgEDavcOB49S+ai0verSls1fh7mCb0YcfVu2T0wKTHn0Q3nisFSrKFCYqKv+1Ld/7
 DXMZGOCgBHaMuUa/gycs5ignE2v6O43gInNQSaMshVC/SvDd8iAN55Q/h2PEwxUpwMFBli/TDRo
 vStoDVX77cVroBYNx/bnvG9syD4wWMi+4kWLwQVnNOTWaqvS1GfMtvEWkWx6Y+9ZK/ZSHdR4VD0
 cdTezTqNA5DC5xBUv3D/nYmLpAHx8NK4/miTnM02a3zZbKbStTJ2rw7okFBdtaQ2AYqutnloQ+R
 tLbMTjxUP26oMr8Xx6XSV0FH0TdHdu8gSnCAdytQaAY5gJSp8KqGf9EnBk3unIMdYnenLr3+Ftv
 QVN35viDCM7GxHMVxxpSHTVu02A3ZhMedLKcbV6RKDIVuHatlEb0GHUj1UtW0UdhDzqWAAbCoSq
 xg2knHsNyttyx3S+GBVdOx9zk59ZNV5hCMPff8DcYC5WmK8R7/1NWpdnisqKDMvjeDWknJPctuv
 KY4VTdE26bIQa9lGlXFl+DGSWp2zI30Mfl+xmm
X-Received: by 2002:a05:6000:3103:b0:4a6:4862:28fc with SMTP id
 ffacd0b85a97d-4e33a243adcmr4813859f8f.7.1796996097606; 
 Fri, 11 Dec 2026 05:34:57 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3ea8c6944sm2517593f8f.43.2026.12.11.05.34.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:34:57 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 11 Dec 2026 13:34:54 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I027a4a354b355f562849b20a893f3121946b9ad2
X-Gerrit-Change-Number: 2418
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2418?usp=email>
X-Gerrit-Commit: 492f6082dc18ba60dac415c40e369c6359cad01a
X-Gerrit-Comment-Date: Fri, 11 Dec 2026 13:34:54 +0000
In-Reply-To: <gerrit.1796940890000.I027a4a354b355f562849b20a893f3121946b9ad2@gerrit.openvpn.net>
References: <gerrit.1796940890000.I027a4a354b355f562849b20a893f3121946b9ad2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkkwMjdhNGEzNTRiMzU1ZjU2Mjg0OWIyMGE4OTNmMzEyMTk0NmI5YWQyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ea363c1697370267c238b0c852afeab600610386-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xc0m8-000000008FF-1o4r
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
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6338770678697019153=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6338770678697019153==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="AeCVdBFXGeU="; charset=UTF-8

--AeCVdBFXGeU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail )

Change=
 subject: mtu: Make BUF_SIZE a size_t to avoid conversion warnings
=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 c=
omment)

File src/openvpn/mtu=2Eh:

https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2418/comment/68f1c005_1f906b97?usp=3Demail :
PS1, Line 188: #define BUF=
_SIZE(f) (size_t)((f)->buf=2Eheadroom + (f)->buf=2Epayload_size + (f)->buf=
=2Etailroom)
> Nit: wrap the whole expansion so the macro stays a single pr=
imary expression: [=E2=80=A6]
Done



-- 
To view, visit https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2418?usp=3Demail
To unsubscribe, or for help writi=
ng mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail
=

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
=
Gerrit-Change-Id: I027a4a354b355f562849b20a893f3121946b9ad2
Gerrit-Change-N=
umber: 2418
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Lichtenheld <frank@licht=
enheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ge=
rrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: open=
vpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <ar=
ne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri, 11 Dec 2026 13:34:54 +0=
000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--AeCVdBFXGeU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by Frank Lichtenheld=2E</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail">Vi=
ew Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0=
;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/mtu=2Eh:</p><ul=
 style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0=
 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2418/comment/68f1c005_1f906b97?usp=3Demail">Patch S=
et #1, Line 188:</a> <code style=3D"font-family:monospace,monospace">#defin=
e BUF_SIZE(f) (size_t)((f)-&gt;buf=2Eheadroom + (f)-&gt;buf=2Epayload_size =
+ (f)-&gt;buf=2Etailroom)</code></p><p><blockquote style=3D"border-left: 1p=
x solid #aaa; margin: 10px 0; padding: 0 10px;">Nit: wrap the whole expansi=
on so the macro stays a single primary expression: [=E2=80=A6]</blockquote>=
</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wo=
rd;">Done</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail">change 2418</a>=2E To unsub=
scribe, or for help writing mail filters, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope it=
emtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"acti=
on" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail"/><meta ite=
mprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display=
:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Ger=
rit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mas=
ter </div>
<div style=3D"display:none"> Gerrit-Change-Id: I027a4a354b355f56=
2849b20a893f3121946b9ad2 </div>
<div style=3D"display:none"> Gerrit-Change-=
Number: 2418 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
=
<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lich=
tenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-deve=
l@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2=
549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Fri,=
 11 Dec 2026 13:34:54 +0000 </div>
<div style=3D"display:none"> Gerrit-HasC=
omments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </di=
v>
<div style=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &=
lt;razvanc@mailbox=2Eorg&gt; </div>

</body></html>
--AeCVdBFXGeU=--


--===============6338770678697019153==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6338770678697019153==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6338770678697019153==--

