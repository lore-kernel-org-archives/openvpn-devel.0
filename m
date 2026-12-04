Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A29606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=jYjfuM/7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jrWDxrcX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=M6uK1dC4;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KOOXOf4M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZrJA5wkwOZa1ppiHADD9t49t4BWjwg3UwPV1Z3OqzGM=; b=jYjfuM/7hfvzmvlLinaBTpVGV3
	pY9jpmzqXlC6/QZ+XQb2+wjcIO0LNqa92W9WmIdZNRoLtdeZDl24+6+sap2eLaQvoWnLLdaLKHYRa
	MNZbC/R7nsoUyJBkH76jJQ4Gwg+i3cjPB4WarYkLXxCDfWvPt+mXOfEFLeanBCgjXCF8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZUUJ-000000003kc-2S13;
	Fri, 04 Dec 2026 14:42:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZUUI-000000003kO-0cF4
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:42:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UPQWYuz+Sl1MiNddu1zKi14woi0CWaWJ65M0fI6a+ew=; b=jrWDxrcXBw/vO9gc0g3ZpZIza+
 TCEB8aCyzFMsCgJ5a674UrM31OvHrm2q/pL6jDBqaWunS2v0nYSuTnlbtnSZPUX0/Xsb5iVY8L1Na
 szf0tpQSKtlKozNbbDNnr+0olOxDmS/r47fvDlGKzZf6iar1nZVyiC2QYN18AqGUQT9M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UPQWYuz+Sl1MiNddu1zKi14woi0CWaWJ65M0fI6a+ew=; b=M6uK1dC4COApNZtYA1y5hIzOL2
 STmaXAIfq3vMHIKpeMTuIWFBHVDaHvqqvyXjD1EslDW5fzNG3TRRpr03ldR1biNOlsfPBnGzGdOtb
 x4K7Rr1gXeLy2++dwzLFSOd7OWDshG9fygrOmGmGZaF517rdfdw9cOQ+mH6uVVbutFUU=;
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZUUF-000000002xH-2JDe for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 14:42:14 +0000
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so716295f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 06:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796395325; x=1797000125; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=UPQWYuz+Sl1MiNddu1zKi14woi0CWaWJ65M0fI6a+ew=;
 b=KOOXOf4MFh9C7FUXznW9E59PY5wGOfeuWtKcPI8H/b0NeXk9W/q3TdHI5KXHxW9Dmw
 /yNKOIhWGqBJmp4+9S044FjGjw1U7bLB/X9+U4X+yKB2Q9f07bzn6HPpG5OhdK7vAdy1
 oVzXe8ecoQAcSY8GOHUyIjQJUhZ2f/5BCWlF9NbLkpowIzjCHIAyXHrfdu1dVtOBOglT
 0AkvcIZ4ISM1VRY9WRyQGMfwL5pTjv49MEgUS8wo+XuigXeHIXiK7PnFNYQmNkzk+LIw
 mBp4TyaaDe/ssq7dPr/qOyVWObj/EUTrkrVCMlwGwwTeNDu02Lh6s0XxTGcGeO7R3MuR
 W2LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796395325; x=1797000125;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=UPQWYuz+Sl1MiNddu1zKi14woi0CWaWJ65M0fI6a+ew=;
 b=DF+pvEijXqzoYOhIWGK1MYM2mns5eU3YJ4+ro5Obr8amZlbLh51o2sJv9ChtPKRxUf
 r11/e6B5ZREFjJmWdWj0Q6Grv3pz8EjpM9N/4dNHHDgh71KEYwmgyKw2TQtMmTKCINcv
 j+do4qw3NNjes0sl2Y6b/uuX03+O2AoNmDK8tTvfixGht4IWz6MHxIIZiRMyCThyukaO
 VCPQQLB6+3Trj2KbySdrUJUh0cw/zxGVYWrWTqPHCmnCLW16q9vPzqI7XaF1e60OZhWO
 nofCsAv5mN7d0gwB1Ke1rqQysCuGpJnCGj46BOhNBRMKAWiR2N9bExDwvSOBHbWERxlv
 uANA==
X-Gm-Message-State: AB4q+uGlrzkx1tUV5uLND2/iZ9qOWbPIbEB4lXZFQQYLajkbbsZuONfO
 YDp+31kMBZtBCaBvBxZ0XHe0mvAHEdkwq9sSiyFCIyAgsHvG3Us/VBUHwNCuIlbx6nu3PeXIsHu
 DuVEJwoD/ruV+C6e9ozfFIZVhFOuuBAIQ7DmjCgBHjvjMM9ziDlceHRt8jrVNrvdXQ6+r
X-Gm-Gg: AZFdTZck/1SBRXEmKEh+ZsyJrtIUO1RABMl3u6m83ROSVZaLqcTDUkrIZ6YisA87/ai
 jk7AKAuxfO1npeLAJv3T21bQgz367FKj0LVjLRdTy+jr9OB4TifkGHIdTBDc+A2YQd0Qu0fQk6K
 L16foPxGfyiKfzrvFI3woIAkVNkkYO+M4g3QJQkEbvrsd4XVlrk+9RIK0mgAbCXBdipTHR+/sYd
 9EEsKnFYb32fH/uDvh+NrUd20Ja+Nicf8y2ZDzGwcLMdMpHlj7vpsdZ5CUOKUN2v6SO9/049FJG
 60uVQg/yp4uoHMVhmbCSCbR71CXN/jcNbeWcpVLLX0E3NfeFb1kl+1WppzpTr3Ayi694SRF9SRy
 oRgQrTmLNpYdM/nSvvyxpk6llMiwW6vVOnvd1Pr21DdG1WRk9c1sZeUke8O2ZsqnOaV7ckz5NoU
 L+Dma58tBFDdYE+zWD1QP1fu41/JrEwiL2gCZql6OANo/k67qNztPnT8WXNb62HhQK9Vn/v4WJF
 4guddPtIgGrsQ1axoHbylNJbycfbJJjA0dpccLydNfxJ4A6TB+Ajc5JH5pifAV/3zFxs/3zxkme
 P9ER594BiNWGewvFvonOtlACsbZvY29JDeHIOCgU7Yn1hQCWnkcKjGrZ6bd3e9H+lV499cgquXG
 yZ8S4mwahYct2Yj6UEECRP8werHFiY+FHYbCWmcEQ/p8O3/utvTsVjg0OQta5qO7yOW+bct5UsJ
 SjgioRyxJPN79QjQ==
X-Received: by 2002:a05:6000:983:b0:4a4:d03b:ef34 with SMTP id
 ffacd0b85a97d-4d1e8611ff8mr4761161f8f.17.1796395324702; 
 Fri, 04 Dec 2026 06:42:04 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1737dac8esm5937618f8f.33.2026.12.04.06.42.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:42:04 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 14:42:02 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I2dd3bad7acbf6a70b3b7f4aa0b0f6b902797f46d
X-Gerrit-Change-Number: 1822
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1822?usp=email>
X-Gerrit-Commit: d27bd060c32a5857317c0c395c93be4e5bd5f9f0
X-Gerrit-Comment-Date: Fri, 4 Dec 2026 14:42:02 +0000
In-Reply-To: <gerrit.1785024389000.I2dd3bad7acbf6a70b3b7f4aa0b0f6b902797f46d@gerrit.openvpn.net>
References: <gerrit.1785024389000.I2dd3bad7acbf6a70b3b7f4aa0b0f6b902797f46d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzg1MDI0Mzg5MDAwLkkyZGQzYmFkN2FjYmY2YTcwYjNiN2Y0YWEwYjBmNmI5MDI3OTdmNDZkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8f8ebacc81d371a1a4272534dbe0416a0827d62f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xZUUF-000000002xH-2JDe
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Introduce
 CM_PEER_TCP and CM_PEER_UDP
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8167203659043764556=="
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8167203659043764556==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="UxHZ6cdu/BU="; charset=UTF-8

--UxHZ6cdu/BU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Gert Doering has pos=
ted comments on this change by Arne Schwabe=2E ( https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/1822?usp=3Demail )

Change subject: Introduce CM_PEER_TC=
P and CM_PEER_UDP
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E


Patch Set 1: Code-Review-1

(1 comment)

This change is ready for rev=
iew=2E

File src/openvpn/openvpn=2Eh:

https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/1822/comment/847f37ac_38dabfce?usp=3Demail :
PS1, Line 486: 
this ha=
s been turned into an enum in the meantime, so the patch will need work



=
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1822?usp=3Dem=
ail
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I2dd3bad7acbf6a70b3=
b7f4aa0b0f6b902797f46d
Gerrit-Change-Number: 1822
Gerrit-PatchSet: 1
Gerrit=
-Owner: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doe=
ring <gert@greenie=2Emuc=2Ede>
Gerrit-CC: openvpn-devel <openvpn-devel@list=
s=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Comment-Date: Fri, 04 Dec 2026 14:42:02 +0000
Gerrit-HasComm=
ents: Yes
Gerrit-Has-Labels: Yes

--UxHZ6cdu/BU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Gert Doering has posted comme=
nts on this change by Arne Schwabe=2E</p><p>Patch set 1:<span style=3D"bord=
er-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;backgrou=
nd-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1822?usp=3Demail">View Change</a></p><p>1 comm=
ent:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0;=
 padding: 0;"><p>File src/openvpn/openvpn=2Eh:</p><ul style=3D"list-style: =
none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/1822/comment/847f37ac_38dabfce?usp=3Demail">Patch Set #1, Line 486:</a>=
 <code style=3D"font-family:monospace,monospace"></code></p><p class=3D"blo=
cks" style=3D"white-space: pre-wrap; word-wrap: break-word;">this has been =
turned into an enum in the meantime, so the patch will need work</p></li></=
ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1822?usp=3Demail">change 1822</a>=2E To unsubscribe, or for help =
writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schem=
a=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:/=
/schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/1822?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I2dd3bad7acbf6a70b3b7f4aa0b0f6b902797f=
46d </div>
<div style=3D"display:none"> Gerrit-Change-Number: 1822 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@green=
ie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-de=
vel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Fri, 04 Dec 20=
26 14:42:02 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Y=
es </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</bod=
y></html>
--UxHZ6cdu/BU=--


--===============8167203659043764556==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8167203659043764556==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8167203659043764556==--

