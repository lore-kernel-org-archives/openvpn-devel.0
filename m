Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9791606A32F
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IIDPbCnZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SXoPZFFK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dJ4QiVKD;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SjQPTGRL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nHlqDGbGonaj4bCw/pZ/w9EpUTUmncf4P1SnP1fhW3E=; b=IIDPbCnZHm6YwxK7W82ZsY2Vfx
	HnynaaIFBFe1Fe/jzH+zzwcrAT+KAMdur0I3lpVos1tlfVx0M43QUkgTzRzHE9vM7dJPVwMTtN8zh
	zC5XVg51DeN5szVtryvuA1czsY1cCp2z5ZFkNWeOYu2NzE+bEpVSPYsCXlhuF4PLE2g8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYR4T-000000004Pr-1BzU;
	Tue, 01 Dec 2026 16:51:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYR4R-000000004Pk-1zp7
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 16:51:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bpswGLCP5X5PBj63GdK/u2tLgseFS+GSsMKzcME4+u8=; b=SXoPZFFK3g6kJ1V/aPbnnHReHQ
 Uz8b2EiAir0I/KOVvMb5XTdK9AbzpZ2PTQ6S5IuNSbAgfBa3HKBNryTHMR5NBclJ1vsivpxDFVV3L
 Kx1uC/WzVL/9hBnuaVsWjeXzhcUcjagrVTAzJ3myCTTzRsf7Ei8HwOzxgfPzKguU9dbI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bpswGLCP5X5PBj63GdK/u2tLgseFS+GSsMKzcME4+u8=; b=dJ4QiVKDimgHygLggiyL+3bFuj
 OweRtVn3KCH80s84SGIXsYQ363W2PLJcyNb7u14rSMmHYOHuvkKxWM4t25AqCycz+dLLSn2q2rRv1
 8gpn0kNKLy6lwyVrXz9zRijYwVMuzMQ3B0L6KyqY86233Q/qZsmexZ+IRLkERTlXgXVQ=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYR4P-000000006wT-2zbK for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 16:51:11 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so10984075f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 08:51:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796143863; x=1796748663; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bpswGLCP5X5PBj63GdK/u2tLgseFS+GSsMKzcME4+u8=;
 b=SjQPTGRLdD+LIAJaSnv3jDCwL+sGu17rSJWHKnzZLRiK3XduPwSZ7o67jrLWIJrnoN
 c9InCrUMmm7eIBR/Npt+a8P8zR3PI+jg6tZi/iQV/nsh042UJFFLde4XWFfabIMDgPD/
 jEsXrvSgTNQW6K3NdathdgfDQj/JuelLZ0Jwpal9oUW0zJSr4P67fSNbAenIvli9R+Pf
 pdrKVgy/To5x8QGGsGuhFbgENoXg8NzciHDKyReOFJJ1PSCdpwnUtpICiBApsflxbnyv
 UC87Vzny8FYnm35YNU/fzJ66eeX93UWCvWlV8fzfwvi0QNt1vx74D768lpT/rfy4I+vs
 jhnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796143863; x=1796748663;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=bpswGLCP5X5PBj63GdK/u2tLgseFS+GSsMKzcME4+u8=;
 b=CdEgeNI3I7hRl+BcX+COewr7/zvBXPKshs4z/mMuQkl2igFTrTkFnbcdLfmxS899IZ
 BYMPArc4HI0az1ClJRzZNaVO7c3gB65et4PnYmpc1NlfsoRSaSyvBs30Ic5/ABaGxJt/
 lQqN69zdNtiTaYt0HWMSobiRmC4oy6McgeRpWTOAcVaQB2tScOwqnw1eF3715VgsU+yH
 h9Enjyp0+MvjmQhHWwTvhE6DIXmRj/+crTvZ3YcL6Sz2WIG6/n7+Z8dBIOBuHQHw50XY
 5wUeQRybMk1F3n9cTesY3E4gkDsnqRZOO1XeQSz1vIx9cJ2p2PPP98Goz89aRGsSI/dP
 oCyg==
X-Forwarded-Encrypted: i=1;
 AL+hErEFO8qcGLWiddnU7KMM3o/VP58V3dkWOCPb88KMEuLLu20oFCO5iyRqtHaSE+RYHhSCwQ+fSIAQt/0BfFqA@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9flYyOiZv1oW+i8c9Xy02sDLGNUGc59D+uuStkVvhfKENcCXo5
 /3+gXrOMM2BiNuY8WebJ5TIc7y0+niKibvveGuP3h3e0w/aWXtQHmWEC34drMY+b+MHZX/WebJn
 ufhbcZwjVlQAjbS3G6DSDGgJfszUcWo2kyPSPBbUwduFCoTjjkCYhJVAfDXOUQWXJrBdqZPPzjo
 +R6Xg/wA==
X-Gm-Gg: AZFdTZcx00ZQrHa2Ny3Q9R/DaGxX+nzK+fHNs3EQHmAVvTRXaAVeebaLj30D+tWN2yM
 Qf/dynhTddwyyyrD0D0A+1PIDlEycv1Vin7/vSnbqOQgIE0MVjjRw1h4Z2i+lI7L0Vn5VKbgYAk
 fEDcXU6vFTb4wy+nTTsE49vRBltwFlU5TOJ9gXmIojkzGdrXjUDIRq+fKgU44q7CorobU4gs3lh
 7ehgVahhsdH1A2B/UOTOMxGzTHtnMo/4TnS2fWZmYIhgsEuOMTsJi1xAqKPLe1d6HEsB1TP7Ezk
 vIus2I6jdrl7FfkUz5LznjqrfSLjvLha/kdLDS49TY5ObJGrAaAJof8V0wl/uz7bOIjvtTa756w
 dIIOm6pJMWdf/mX55YJbG/1MXsWGN2frcNCdI80PgSqwuOBmHubgA9/yHD+RfxOH4rIv4m1uU01
 e4nLVCsfxElz5InAZYYlkM7EifsjuWUdgzky+7P5CncpfREHMnIP2hUc6bfwjiHuwqnZUw55SuI
 05n2dvQhEvIXwJDebEmTjfba1IiFwYSHaeCTSt1Y4nFhuD2+zl0Qr22aEi9IqRbHRmpnRFCDKgh
 VDx+MLafR2p0tupP+FpCmBdL2kNpjyPGX7EwW+D56+MqFk4jd923518D6G1aI79A98BQEKkKacE
 /uJIfvzVuEZrrsRLXrELhMs2gN+tUS4th4hcmr+yqWymwwIUd7b5rtGkh72g7jHhomvxIelEbpQ
 Vcj1e96LriKJsVtQ==
X-Received: by 2002:a5d:5888:0:b0:48c:4a62:9af7 with SMTP id
 ffacd0b85a97d-4abb70d6148mr65756855f8f.28.1796143862177; 
 Tue, 01 Dec 2026 08:51:02 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a680483sm72459042f8f.28.2026.12.01.08.51.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 08:51:01 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 16:51:00 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515d6
X-Gerrit-Change-Number: 2379
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2379?usp=email>
X-Gerrit-Commit: c091257ee0a9cbf2c459f031e88c010e314d89cf
X-Gerrit-Comment-Date: Tue, 1 Dec 2026 16:51:00 +0000
In-Reply-To: <gerrit.1796058651000.Ie5d209e05b6882ef679e5c5d95711c8f416515d6@gerrit.openvpn.net>
References: <gerrit.1796058651000.Ie5d209e05b6882ef679e5c5d95711c8f416515d6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDU4NjUxMDAwLkllNWQyMDllMDViNjg4MmVmNjc5ZTVjNWQ5NTcxMWM4ZjQxNjUxNWQ2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5fe539ab8e08ab491daae2dfe27a3b45a57a673e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xYR4P-000000006wT-2zbK
Subject: [Openvpn-devel] [S] Change in openvpn[master]: fdmisc: Avoid sign
 conversion warning on Windows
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
Content-Type: multipart/mixed; boundary="===============2950694118919821112=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2950694118919821112==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="mwCJkdlKL0o="; charset=UTF-8

--mwCJkdlKL0o=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail )

Change=
 subject: fdmisc: Avoid sign conversion warning on Windows
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

(1 comment)

=
Commit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379/comment/ad=
8aacc5_ef6fdfaf?usp=3Demail :
PS1, Line 13:   so removing the pragma
> FWIW=
, AI thinks that the system was musl=2E [=E2=80=A6]
Done



-- 
To view, vi=
sit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail
To unsubscr=
ibe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet=
/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
=
Gerrit-Branch: master
Gerrit-Change-Id: Ie5d209e05b6882ef679e5c5d95711c8f41=
6515d6
Gerrit-Change-Number: 2379
Gerrit-PatchSet: 2
Gerrit-Owner: Frank Li=
chtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-ope=
nvpn@rfc2549=2Eorg>
Gerrit-CC: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>=

Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-=
Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Tue, 01 Dec 2=
026 16:51:00 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In=
-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--mwCJkdlKL0o=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by Frank Lichtenheld=2E</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail">Vi=
ew Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0=
;"><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=3D"=
list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;=
"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2379/comment/ad8aacc5_ef6fdfaf?usp=3Demail">Patch Set #1, Lin=
e 13:</a> <code style=3D"font-family:monospace,monospace">  so removing the=
 pragma</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; marg=
in: 10px 0; padding: 0 10px;">FWIW, AI thinks that the system was musl=2E [=
=E2=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wr=
ap; word-wrap: break-word;">Done</p></li></ul></li></ul><p>To view, visit <=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?usp=3Demail">chan=
ge 2379</a>=2E To unsubscribe, or for help writing mail filters, visit <a h=
ref=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E=
</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div items=
cope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link =
itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2379?us=
p=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

=
<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=
=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:non=
e"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change=
-Id: Ie5d209e05b6882ef679e5c5d95711c8f416515d6 </div>
<div style=3D"display=
:none"> Gerrit-Change-Number: 2379 </div>
<div style=3D"display:none"> Gerr=
it-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Frank Lich=
tenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-CC: R=C4=83zvan Cojocaru &lt;razvanc@mail=
box=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel =
&lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&g=
t; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;a=
rne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Co=
mment-Date: Tue, 01 Dec 2026 16:51:00 +0000 </div>
<div style=3D"display:no=
ne"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has=
-Labels: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: R=C4=
=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>

</body></html>
--mwCJkdlKL0o=--


--===============2950694118919821112==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2950694118919821112==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2950694118919821112==--

