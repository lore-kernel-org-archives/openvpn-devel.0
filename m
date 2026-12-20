Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF07606A31A
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 12:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Q4VdCoXG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HuNNVstC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=i13QD15+;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=an5uOxa7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xhJqbOxUcXSzIdrIHpiyB6Lu0+Wya9rMGmnFbCGO2dU=; b=Q4VdCoXG9LE+KfKXECZfJEoK8W
	WLAMz4abGK41+DN8yMCuzb6J8nXJ9C6E8VR5hApyQklXLQRrmTnvjRndivUbbyOVXnN1kBw/9FTwU
	rJ8JuOjRyY1RJCkmAiR+lQuKE8B9tfvHIqo+mkSVC+fh0FEOtoxS2fQzDXrwR97d2WJg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xfFdH-000000006Ks-0sK8;
	Sun, 20 Dec 2026 12:03:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xfFdG-000000006Ke-1QYz
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 12:03:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=q8vJyRjSu+VfFLJ5Daszw7exWXNw9LFjzrYXOCTM21Y=; b=HuNNVstCVTZkivNZai5Eq9a6li
 4oTF9IGeKrbPvnxQhN4YhTot3T6ldgdR4Ir+YWErPkZ6a/43q9sqkhrzOEUNFR90UThNIYl2SzT85
 INnZEPqlAvFERhpDjNWISl+ar8xGrIsabDJxIF+v+bzs3XkF7eEoUb5SbvtSsl87kA20=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=q8vJyRjSu+VfFLJ5Daszw7exWXNw9LFjzrYXOCTM21Y=; b=i13QD15+NmaYvdwlz8RvW6ZvGH
 /6dPHtsF5M/W94IlbRc7x0xBPC2BR0jsqLLfMcoevaCLmRipUWu6ZgtnQ2snDyI5vgIF0vMrLTf2Y
 oIfFmal/t/zAaBpm9C3U32KtB9nckXsJiBjMSGru7CICpqhEs0OESXKVeM4Lkh3cjPDs=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfFd5-00000000347-1cUt for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 12:03:08 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso5546265e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 04:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797768181; x=1798372981; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=q8vJyRjSu+VfFLJ5Daszw7exWXNw9LFjzrYXOCTM21Y=;
 b=an5uOxa76y2oYWeIix/v3misYGF8sM+COPnJSDaTu0Kl5rIi/1kx7ozpPXYjyL1vG3
 ZUMFSdL2Y4QpnA/ou83vF/8VTMx9t2MlCAgG3Pv2e+rcYb5eOSt+D8WtLpiW1nVaph7f
 7qXikmVMHeOuX0XkdUe+pMK21NegxFY/9nTUz8RIZcFrx1TsH6yTKNEp+gb6PecTJ4kq
 eJ/SUrUqM4+a9+mX9dbLRqlsuAe7/AhIRzs6/8T0zsiJPZluUTOCa/oFQw1tfnCj6aWX
 BbagO9TbMeN/hrDUf93D4Xx7Zpqig2sp2yffB+9vfavTx3jhSPiX8XFcTWwB0XmZlTN9
 4jGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797768181; x=1798372981;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=q8vJyRjSu+VfFLJ5Daszw7exWXNw9LFjzrYXOCTM21Y=;
 b=XPNuRdVv1ldFQt4JhIqLnZhYvJeLf2d1yyM4lWok6hKS5m3ztdPS2C9haCe7A4+X+n
 JOXSgL0OxA8mTLjmf2sSA4irPMIq8aT3cKUfZv1E/Z6l30Fn3dXWFHfGB7RGOGkFIfAD
 e/G/Voo30KMmD5gMESpfK5ieMPLx6tn0miQVFTUeocwFzM/9zGhQO9Y1H3Gd+jE0+fcd
 pv4BSe4JiWZz4A4XtyJ0FTvAUfEUY9WD9AWiPz9SZWRPLQ1LuRrq8QkEEzs328rIv1Ew
 8JJKqWmpmkGeD9VWDEH5tZaJHUpq1DM7Kg8jE0W1LjYI4nQRLW+LDkmxeW9Fkw4o7RKa
 VPjA==
X-Forwarded-Encrypted: i=1;
 AL+hErH7UJ3PZ2ZTT4x77h1kebeZ+vdzPba2CzLd539fBG4bLcYYtjniY1Mshs13DfbVUqn87lwHY+AYoC7PXXDy@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFbsMROEnTijS4U1/r6oKh3hZV/sIv7GvN9FTCM1lIPrjRFedYT
 MVg4G77EwIJabW51+cC1Mb6asjPWTaXKdXn4exQyQKx5IpgfFMOnLTQl6k0iuOVEYhKodTQeZBz
 J8SSI/wLsp6wbttP7C02U4cs5yFYoHMuyH3UvgbK24p3xtLBk465ad/7UNFij1WUCO6gSPXB0yj
 b+VHqp7w==
X-Gm-Gg: AZFdTZdCsf0y6Eyf3x9AqGGKsN79NtJArSEpdshAYgwjYxw6YPsBSWEG0u9gtacLnsQ
 WxqjDmPKaULNH9V1oNVi5jTN3oSmWXXBypUN0gOYmZAVa07ZdYJojVp32mGVXfiu27r5puBa6QH
 3q0j5lTr2mqfDqfzHjL0hpAJJRYmrB0YDsKgHKr7P2X5gsGYxbdpryKpkoWvtJaK9TebMMcyV5J
 FvJ9+hTabZP9aULxkG1r6bybb+bneoFuqdEYLi9kEWr0RiBUF4YPljYSH/pPq+VjD5bMh2ARvac
 YAjDg1n83uZBQ7BD5TfFACv3eXHMYW47E6LXPbDTeVFmZ7muQlwpWypiKyRHkuSZ8IcCVNNOF2n
 ZLC184SG4smeLQ7wnDd4Z0Cj0OB/MW8gbDH2ijxjpn8ijCLU/qRYmC/JdLGUsicpTYetERhmo+f
 XqNfOXNaMwzcSgCLE+2rrlh84oUKJ4qbKzhG2Au0deHCGWZ1Kwv0D4ZD+UiTGABSJTD3Y96FZr6
 XheORYlu2udyCqlKLltYDGaUPrkjOtL9/QWnYEF3andFZEVnrDCW+ic8eNddTIS+xRiaHZ/cyua
 eTUH64/+yFxfUFe2ol2mJehtic3r2MWO0NeGjUFltCKlZxVUcL1B2zZKLsD4kZSVg6Ph06BEpW0
 KbHS9w6ky9fmC//Sc47+bT8GfZYN/vlluD2x/qp76ToOJSgf8vXPMjxMgQB1GFEKqBTShcSUIXf
 WjJ/bh1CtNGzaQ3zoZ4mmh5U4HoSNdDhpIGgGCb7BORYCzLkRlGs8WQAJcsN4=
X-Received: by 2002:a05:600c:6748:b0:4bc:d9d:530b with SMTP id
 5b1f17b1804b1-4bdb28aa177mr63924085e9.23.1797768180651; 
 Sun, 20 Dec 2026 04:03:00 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb0dd40bdsm77584755e9.2.2026.12.20.04.03.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 04:03:00 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 12:02:59 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 39
X-Gerrit-Change-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
X-Gerrit-Change-Number: 1747
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1747?usp=email>
X-Gerrit-Commit: 769e6e95835a99d72ca5505a938a1c447f851488
X-Gerrit-Comment-Date: Sun, 20 Dec 2026 12:02:59 +0000
In-Reply-To: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
References: <gerrit.1782719911000.I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkk1YTdlOWUxM2I5Zjk1NDhiN2ZmNzE3ZGFhZTJiNGE5Y2RlM2MwNmYyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5ca4346236cac39c6a8b9f95447bf8b742a660d8-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xfFd5-00000000347-1cUt
Subject: [Openvpn-devel] [L] Change in openvpn[master]: probe: Add
 --server-probe to order client remotes by probe
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, steffan@karger.me
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8683889378031372615=="
X-Spam-Status: No, score=-3.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8683889378031372615==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Vr8WZUsrPJo="; charset=UTF-8

--Vr8WZUsrPJo=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Ralf Lici, Steffan Karg=
er=2E

Lev Stipakov has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail )

Change subj=
ect: probe: Add --server-probe to order client remotes by probe
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 39:

(3 com=
ments)

File src/openvpn/probe_client=2Ec:

https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1747/comment/4de734a2_f5dd4828?usp=3Demail :
PS39, Line 60: #de=
fine PROBE_CUTOFF_MS 50
> Isn't this very short? It might be enough for sce=
nario's where at least one of the servers is nearby [=E2=80=A6]
The 50 ms o=
nly matters before any reply=2E I'll start the cut-off from the first reply=
 instead (not before the last send), and drop the window to 500 ms for when=
 nobody answers=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/commen=
t/452b0637_a53b42d7?usp=3Demail :
PS39, Line 273:             && addr_port_=
match(from, &targets[j]=2Edest))
> Should we match on the source address he=
re? The RFC doesn't say so=2E [=E2=80=A6]
I'd keep it=2E The connection its=
elf only takes packets from the server's address and port (without --float)=
=2E


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/b2aff001_2a0c=
f9d3?usp=3Demail :
PS39, Line 440:     if (!c->options=2Eserver_probe || !c=
->first_time)
> first_time stays false after a SIGHUP, but we reload the co=
nfig and conenction list=2E [=E2=80=A6]
Agreed, I'll probe again after a co=
nfig reload=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/1747?usp=3Demail
To unsubscribe, or for help writing mail filters, vis=
it https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType:=
 comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5=
a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2
Gerrit-Change-Number: 1747
Gerrit-P=
atchSet: 39
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Revie=
wer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ralf Lici <=
ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>=

Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-=
Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Steffan Karge=
r <steffan@karger=2Eme>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc254=
9=2Eorg>
Gerrit-Comment-Date: Sun, 20 Dec 2026 12:02:59 +0000
Gerrit-HasCom=
ments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Steffan Karger <steff=
an@karger=2Eme>

--Vr8WZUsrPJo=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Ralf Lici, Steffan Karger=2E </p>
<p>Le=
v Stipakov has posted comments on this change by Lev Stipakov=2E</p><p><a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">View Ch=
ange</a></p><p>3 comments:</p><ul style=3D"list-style: none; padding: 0;"><=
li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/probe_client=2Ec:</=
p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; paddi=
ng: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/4de734a2_f5dd4828?usp=3Demail">Pa=
tch Set #39, Line 60:</a> <code style=3D"font-family:monospace,monospace">#=
define PROBE_CUTOFF_MS 50</code></p><p><blockquote style=3D"border-left: 1p=
x solid #aaa; margin: 10px 0; padding: 0 10px;">Isn&#39;t this very short? =
It might be enough for scenario&#39;s where at least one of the servers is =
nearby [=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space=
: pre-wrap; word-wrap: break-word;">The 50 ms only matters before any reply=
=2E I&#39;ll start the cut-off from the first reply instead (not before the=
 last send), and drop the window to 500 ms for when nobody answers=2E</p></=
li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom:=
 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/4=
52b0637_a53b42d7?usp=3Demail">Patch Set #39, Line 273:</a> <code style=3D"f=
ont-family:monospace,monospace">            &amp;&amp; addr_port_match(from=
, &amp;targets[j]=2Edest))</code></p><p><blockquote style=3D"border-left: 1=
px solid #aaa; margin: 10px 0; padding: 0 10px;">Should we match on the sou=
rce address here? The RFC doesn&#39;t say so=2E [=E2=80=A6]</blockquote></p=
><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;=
">I&#39;d keep it=2E The connection itself only takes packets from the serv=
er&#39;s address and port (without --float)=2E</p></li><li style=3D"margin:=
 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747/comment/b2aff001_2a0cf9d3?usp=3D=
email">Patch Set #39, Line 440:</a> <code style=3D"font-family:monospace,mo=
nospace">    if (!c-&gt;options=2Eserver_probe || !c-&gt;first_time)</code>=
</p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; pa=
dding: 0 10px;">first_time stays false after a SIGHUP, but we reload the co=
nfig and conenction list=2E [=E2=80=A6]</blockquote></p><p class=3D"blocks"=
 style=3D"white-space: pre-wrap; word-wrap: break-word;">Agreed, I&#39;ll p=
robe again after a config reload=2E</p></li></ul></li></ul><p>To view, visi=
t <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747?usp=3Demail">c=
hange 1747</a>=2E To unsubscribe, or for help writing mail filters, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1747=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I5a7e9e13b9f9548b7ff717daae2b4a9cde3c06f2 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 1747 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 39 </div>
<div style=3D"display:none"> Gerrit-Owner: Lev Sti=
pakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan Karger &lt=
;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-CC: ope=
nvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt=
; </div>
<div style=3D"display:none"> Gerrit-Attention: Steffan Karger &lt;=
steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-Attentio=
n: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-Comment-Date: Sun, 20 Dec 2026 12:02:59 +0000 </div>
<di=
v style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"disp=
lay:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Commen=
t-In-Reply-To: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>

</body></=
html>
--Vr8WZUsrPJo=--


--===============8683889378031372615==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8683889378031372615==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8683889378031372615==--

