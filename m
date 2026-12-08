Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3233C606A32D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 21:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=CGiJAxoH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=h/YCh9su;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dkrcc7N7;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gTqJOwti
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b3K0lXkxTM2a5EV1YvZYqUEA2MNRQfJ+TuG8xoSbAf0=; b=CGiJAxoHbm3NlBF90KVkmMaDlX
	7M9D9up85jesnGLG3aLK4wa7lhJbX9YGLMi0lr2RQHywVmP6gdS2jdqwY31sss2z3y/L0R2qneKZj
	BByNsyGMgWM0NYoLsUN9k9WYEN49Dms5fTZCtMC3WaEzWaN2OyYJT2xi39YgZ8iiPokQ=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xb2I9-000000007M3-2MY5;
	Tue, 08 Dec 2026 21:00:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xb2I7-000000007Lx-368Y
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 21:00:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7koKmtZ4pTikLxqmuFzoEVMNEImZ3lt+1iMR40MWxy4=; b=h/YCh9suO1R2c9u2iiW2YKsF0R
 DHYFqPswvzBerdwBKp3geN2ZHFe0cp7oD/0t65ozB+/E/wEE3V183uXVHMUjbBRRTx15RXRck3k6R
 qGejQXrkgFWkIP53i2+8t1c7zah+r2/wWuEtTt+2eP8OgwIziKH7LU/6zu8gsntoS4U0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7koKmtZ4pTikLxqmuFzoEVMNEImZ3lt+1iMR40MWxy4=; b=dkrcc7N7P/uX43Sr9JS5kfbI33
 ykSF6bpdzsYdKWtWjxtZOWqfhq5Xh5bMDmz/4UcOQJ3r2f8GrcYPl8Xh2VXypgv+pkZb8SsBXAkDT
 Wegz9bgEE/bGYXJvoG2tY1KFkXV6U92sVOYd3pSVEZjENSRYcxFCoUQDKtX8XSiKMW40=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xb2I5-0000000042z-48SM for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 21:00:03 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso172187f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 13:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796763595; x=1797368395; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7koKmtZ4pTikLxqmuFzoEVMNEImZ3lt+1iMR40MWxy4=;
 b=gTqJOwtimajVfSEZ+ZzaYDs/Rgm84aZm7kTDpw07J6sfNaoBIjsWKpByVe0ZWugK3Z
 jHG3TAyj7nRIL2QE01aWBqNYOCBDfvEBLTyk/MNND4fU13VMmIMB3WpPd1hpRZz+AITx
 sT5wbb3RAHKhKE4zu9FBQM44AvD7f9nZMcUYjEuJ6FPjrqCZ2WawkjtpdRJfw1RlDiOB
 yCjqM7b2qHeNcLd/j1o6tt7PSnCfGunzjDteZ7sfO9gEIau3N0aXN5UunoMOwvEkZgD4
 1rNfoiI27WM6QeSSxxZ2bHBKbJXdv5O1np6Gix3/7RhtisS4OcwkQ7FLoE6uvl89nld/
 t6ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796763595; x=1797368395;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7koKmtZ4pTikLxqmuFzoEVMNEImZ3lt+1iMR40MWxy4=;
 b=M+Li8NmEIi/RlBFDdVXX03poy11AfmfIlKV0TIu2+WgRzEaxaYBKiQbswVVHrePrM0
 YX3ix2ROgEiiWaIf/1A2ryuoOlbbVK56Fox5xtRvGksZI90ikyWkeDGJjvWCvxWF3JKX
 44whDLXlDg9Vcn3Pt0PrgAbDOsSEgEWPPc8Y+FUbR83HZA8NctWkCYVb8tg/YuXvjL4v
 Qo8h0wkSHDa1sPE3lvffi8ZDB4bWXUtc14wxZED2C32i5JxtES06x3OFzvpGzFzyjQ+4
 7O1o1syfpZPXtcCsCJdLyfjtXPFrKoAJxSUs3YlTs850ITGscxoq5lpPqIiSFVZ2ZOkz
 W4Bw==
X-Forwarded-Encrypted: i=1;
 AL+hErGFE+t5WYznAGbUOokK5Ef3BN546Qy5BKMCyJM37zVV5pUgeUpAXVMUD52QvqMz0DSQPnK3dNYu6uAHbS17@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFqReG0Jh4/wqe7HYvvhM7nI0B87Z7zWVI36pd+PjNlPCW8J95u
 ny3zelCnGccf4hTE5tZfonimxuZaztArtZkmthmb+xRut6YQqiPs6yakld6YhTOgIaWvA5tR0HF
 fdIbi/8u7nVZwO8OiN/lPVAWeJTNZTK3T16ICzk6ZfT+8EyuJ/dY6AGx/ItG3Be4JdYa/m6gIA1
 /L5mgkIg==
X-Gm-Gg: AZFdTZfT4ExHu3gv8eKEj7rQnZrJF+AUwVyF0Ko6yPqmYKD+OmaEmzM+lhxeRHdBWVP
 JIl3DkqHiO6KCOtWQ2SZ8U1pnUjd3GJjeyOjRnW3OzkQ7jjh6UiUNOPBDWMrxyEIazjio7X6H7P
 822YEFi1DGUKV9yur/PQP2AUslhx4a343rZBgAd8YpzLdFZ5GaHAwuKgXEiIKWmKmOllxO2sj2+
 lblEYXGSFo9JpmsWJLHrZbAPM0i6tY4BACwPsI9AbeKlN6mmNcuMrrFa77UL3Q9q+6182cfBI7a
 4GoOff6/rWQKqu6jUmCt6bwFctCGkWEze7b2tosKTVBDo/9eU5zbIWOqhCakHZMXOiim65iG0gh
 NtS4O9YhhSTx8f/z3oge9u4d+SiggmtZyq6PjPOATtc/bQE1P4V0427MBAgW0uF4qjVEESQdtMf
 p0UhZxi3kevNwUf4cyGmpJexDWXUQZ7QbQG/Reta+MqsxglUIdmJtAsjvgGtsQeG2w9FkwuIlM1
 eS0Z+d4XB6ZRyrQSVhhYfvjX1BmfXN6qmZWbOGdGLBg4JKsV9w4g6tuKOXeLpN0hZo2UaHQqqsa
 DG0dF0aWyV8YxPLpRxtjIeNqpsQHcTo+KTAONL8XXnSc//1JGMjxIOxMSH6AAO/LpaWUQYAmgvQ
 WoNZnmQcCbHZ0GgRijRP7s6NqqCri45l/0UK1k/R7IMu49HsDon4Z1zgjqdGL48OEtXkdlr0Hol
 3ZBQ+zWfZLY9Uqwg==
X-Received: by 2002:a05:6000:607:b0:4b7:760c:70db with SMTP id
 ffacd0b85a97d-4e0439edf72mr1109033f8f.4.1796763595096; 
 Tue, 08 Dec 2026 12:59:55 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be5dc3sm1216461f8f.14.2026.12.08.12.59.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 12:59:53 -0800 (PST)
X-Google-Original-From: "Ralf Lici (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 20:59:51 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ic8c83132a4de64f27e6453ddb90ebcf137500db2
X-Gerrit-Change-Number: 1735
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1735?usp=email>
X-Gerrit-Commit: c49b4985d3b951e79ede05f81314b6c9c51d2371
X-Gerrit-Comment-Date: Tue, 8 Dec 2026 20:59:51 +0000
In-Reply-To: <gerrit.1782545314000.Ic8c83132a4de64f27e6453ddb90ebcf137500db2@gerrit.openvpn.net>
References: <gerrit.1782545314000.Ic8c83132a4de64f27e6453ddb90ebcf137500db2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNTQ1MzE0MDAwLkljOGM4MzEzMmE0ZGU2NGYyN2U2NDUzZGRiOTBlYmNmMTM3NTAwZGIyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <62793a886bc3641a1e3acd7d02b193ca8b3a48c6-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xb2I5-0000000042z-48SM
Subject: [Openvpn-devel] [M] Change in openvpn[master]: tun: create and
 destroy Linux DCO devices with --mktun/--rmtun
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Ralf Lici \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: ralf@mandelbit.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Ralf Lici \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============9142262999671756602=="
X-Spam-Status: No, score=-1.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9142262999671756602==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6Hszy4uPdJg="; charset=UTF-8

--6Hszy4uPdJg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Ralf L=
ici has posted comments on this change by Ralf Lici=2E ( https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/1735?usp=3Demail )

Change subject: tun: create an=
d destroy Linux DCO devices with --mktun/--rmtun
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3:

(1 comment)

Patchset:=


PS2: 
> I do think this is a useful feature addition, but I don't like al=
l the extra code in `init=2E [=E2=80=A6]
Agreed, PS3 goes in that direction=
=2E `do_persist_tuntap` in init=2Ec completely loses its `#if defined(ENABL=
E_DCO)` section and the backend/device-type details are handled in tuncfg=
=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1735?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ic8c83132a4de=
64f27e6453ddb90ebcf137500db2
Gerrit-Change-Number: 1735
Gerrit-PatchSet: 3
=
Gerrit-Owner: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Att=
ention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Tue, 08=
 Dec 2026 20:59:51 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comm=
ent-In-Reply-To: Gert Doering <gert@greenie=2Emuc=2Ede>

--6Hszy4uPdJg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Ralf Lici has p=
osted comments on this change by Ralf Lici=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/1735?usp=3Demail">View Change</a></p><p>1 co=
mment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: =
0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"=
><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4=
px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1735?tab=3Dcomme=
nts&amp;usp=3Demail">Patch Set #2:</a> </p><p><blockquote style=3D"border-l=
eft: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">I do think this is a=
 useful feature addition, but I don&#39;t like all the extra code in `init=
=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: p=
re-wrap; word-wrap: break-word;">Agreed, PS3 goes in that direction=2E `do_=
persist_tuntap` in init=2Ec completely loses its `#if defined(ENABLE_DCO)` =
section and the backend/device-type details are handled in tuncfg=2E</p></l=
i></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/1735?usp=3Demail">change 1735</a>=2E To unsubscribe, or for h=
elp writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/s=
ettings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://s=
chema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"ht=
tp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1735?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: Ic8c83132a4de64f27e6453ddb90ebcf137=
500db2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1735 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Do=
ering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> G=
errit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-op=
envpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attentio=
n: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Comment-Date: Tue, 08 Dec 2026 20:59:51 +0000 </div>
<div s=
tyle=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display=
:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Comment-I=
n-Reply-To: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body></h=
tml>
--6Hszy4uPdJg=--


--===============9142262999671756602==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============9142262999671756602==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============9142262999671756602==--

