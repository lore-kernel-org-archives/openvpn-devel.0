Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5154B606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Udxd9YZp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=H+8jXbep;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lNSMW3x9;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=SO8VKPy+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P1bhW+ebEosqLkY18Ls8aveRfon9WfbPm0lERhy1Scg=; b=Udxd9YZpDqlQ5AlEWYkTQSNioq
	00weZNVXcNv7Aqs3W5Nx6l2xTbK/jEInoTfjSyznr2p/2YR9P9Umt6RfnGz37/v69xI33RvsKhmSn
	fBhk0es3pzwEDzMnxb7SQkAcWIUptI9pdHAbuhSEnBSpVt2Rod9hw88rXElRCE3k9f7g=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg415-000000000Wm-22W5;
	Tue, 22 Dec 2026 17:51:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg413-000000000Wf-3Hyc
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:51:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CHoumwujl83Ymk5iAqqhrzMCZQLbqpHh5CAjrSdIhQc=; b=H+8jXbepdf8FsiJxnCzxie83Vr
 3gykpKeu7ROR5CTzmu3BzXQtgkuqeTHxdbYamF3yHzCztMZzn3HgbpcmszMdZfELQtvtQe9P15d03
 G2GqizVhcqJDBYavcIJ19bcEz3155EX+8PN2I8IJKZP/q/iNTVpedE8b3DfTdKlZ/OIk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=CHoumwujl83Ymk5iAqqhrzMCZQLbqpHh5CAjrSdIhQc=; b=lNSMW3x98eCBnS7CaFPg7UfYcx
 rw3yYdrBVmfXfivjAiLzdk4C79iVyJXoRYN10xxNQhtVSJei3YGFAMr2BjD+cV09aZbpc7nEQIaV0
 8a6BDBQZesdT9/rBiloVJ1WyvBg9P6ws/NbqNW+t1rH1okpBKE5AL9bS9lRe6ltCPV+I=;
Received: from mail-wr1-f47.google.com ([209.85.221.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg411-000000001CW-0Cep for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 17:51:13 +0000
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4ec2f1f8ebcso560170f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 09:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797961864; x=1798566664; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CHoumwujl83Ymk5iAqqhrzMCZQLbqpHh5CAjrSdIhQc=;
 b=SO8VKPy+zWbRgUk+1+xIou/OUSH0FrS3jS0OzTD1qjIOQZVPHJmjUwmsi4kP8Ac0rJ
 dd3RsxPMxkLho0/hpGul+EW97Sg0wVabm5P9V+l8QnAgLVYKYWr6cf6fRDn5WlwL7VRq
 i4CeHRVZUOxsOIOyZbX0uot7AzP3l8SoHFfS55yMgDwoox2wkM3/cN9E7O/aquLko9t5
 mFS6ZJ/GkAwl4swsaFp8CeQV22yZiC7WxeJvuEgib0bWGD1LKK6LtIzDRSGi+2fh3HTM
 eJ8GYvAasvEfzMZLYEKX7Z0AH6y3sLJy9XmqAnmTepUl5EHgsQkhY6sp2C7/R+4K4zjt
 zR0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797961864; x=1798566664;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=CHoumwujl83Ymk5iAqqhrzMCZQLbqpHh5CAjrSdIhQc=;
 b=n3+YiisNWXRRB2kkORXRUqNBfp3X0CAVGT6xO54KUb0YJ8IXkKQC3KivKSQqGVwaAQ
 9zjzIguMhv6KlPjJtpQUuaFPWuMhQxl9jby0QyBnpfcAB+zHgGsdu4JhnflPNlxRa7J8
 PGDSTYlE8fJYAcWzqKbDpzULuqkO863NeVHjzrn+u/CXFX78qWTcLCW+MZfrZ6Qnyw7n
 zpRfOayLMsbSDHIiTDCkWyPgmNSftRR5xXngGErWuJ64ogRQ/qqH+qALEfosL4lb4XJ7
 KtLz8b3TprpQqVaE5Sh8yo5X2VrTHzr6L0u/8umycQFnx8q/G0ZdXTtyPc6F6L/AJyUR
 8+Mg==
X-Forwarded-Encrypted: i=1;
 AL+hErEC2dFfvAIepjF86dt7pa2LlZezIyUHYJRNrGSHaKEC3e8kz+Pp9ov02aRI1yHtej8aHxWUqvBtLXM9ZTMv@lists.sourceforge.net
X-Gm-Message-State: AB4q+uG6xyOccXMmuDEgzDumay80cKnSaAx+cF/U87jNwl57kNqg+SMF
 bQbvjHowTp48D1I1P+divJv/i8mJHwLnXSRitYU2DoO8DfK0RVXUQyF9vYV6/psCJmgMEOuUV8J
 W75ABAMRP3OImqHK7A8PmXAZIYZ6jhryPv2Fjf32SPGpthzBoM7itxgIcBwnm/ugd5Kxo
X-Gm-Gg: AZFdTZef2HuLjShQ7zE6XbxsYCiuSw01O358/uUqWBbDs5l4xBJqX59O0jisqAzprzl
 7WTNCxMne90udAR6XiKkE7ODRSCSluqRtBT6t7N9Xm1HswMgrLRuTr6AbivEPhEAYVsoohaa5CN
 ubgGYB6MOeGCtMwJI5sHlttbEQOWPJqub1mkOznYFXeur3tg/8YtGidZc9EXUMT3Vs6twJDpWJe
 FeNGDlL/rhuHO6eNqSxPl1HXANimPGrb76BlM9Ywto5rEKCctbULt7jb+TnDyN3nEa0UCGuPL/a
 PKy5RmKBexNELAWOxFgIK5i3rsVITY9DswgJItekMPZYHL7NVYFloy2rRKJMujMJMOASvCVevSD
 EdRr+aYbHxI26b4IpaSbgVvqaeiMEPdAs7V3dcHekcCLJNdYlGdosYxvYnfhoqTeOJt4N5Mr7vU
 Q3eDwiwrcKxEQm/QN94x4ke/K8YshQUoZipMzPDfSIWRzBdgoPF+Q6phGFfAdFo6tBlg1R/6LNt
 B/iP1HNE858kgQHfNKxhFQ594E2LlKcFRdkDyUtINAXp1lP8EAcmP8/GcnEdTH1VZNCoAFrrcqa
 v+o/0QUr1Le1W3jhJ2pmSLneKL8+cc4kavzyzl9qD811fhSDOJCcP+0j0dRtaP+5IY87JZtjhxf
 o9QOYsT8ojfET30an5st4BmRtVmnYabwg3U0IgLzeqNsnY5CIMa+VALpFzSshkH/Fv3ZHV1sKfm
 s9BCCXK52rw+NQsGqDD6xpUKiCEQLmpiBND2HVW54aNmAVw6paYKkyv2tGt0JP
X-Received: by 2002:adf:e70b:0:b0:4aa:d196:f329 with SMTP id
 ffacd0b85a97d-4f00dc04a08mr4686479f8f.27.1797961864311; 
 Tue, 22 Dec 2026 09:51:04 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f135d086desm3792415f8f.32.2026.12.22.09.51.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:51:03 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 17:51:03 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6
X-Gerrit-Change-Number: 2180
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2180?usp=email>
X-Gerrit-Commit: d074845b4d831ecc3fa69ba59f7a6155ec8a3279
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 17:51:03 +0000
In-Reply-To: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
References: <gerrit.1794489219000.I4b07dbc6ad1f29021e1be4766500f4d291bbadc6@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0NDg5MjE5MDAwLkk0YjA3ZGJjNmFkMWYyOTAyMWUxYmU0NzY2NTAwZjRkMjkxYmJhZGM2QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c4b815338a55193196b623862cc01f1e3d56838f-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg411-000000001CW-0Cep
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Free address lists
 by DNS cache ownership, not --preresolve
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5628617544199284350=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5628617544199284350==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="2Y+871kBfXY="; charset=UTF-8

--2Y+871kBfXY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Steffan Karger has posted comments on this change by R=C4=83zvan Cojocaru=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail )

Change=
 subject: Free address lists by DNS cache ownership, not --preresolve
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 4: Co=
de-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2180?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: com=
ment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4b07d=
bc6ad1f29021e1be4766500f4d291bbadc6
Gerrit-Change-Number: 2180
Gerrit-Patch=
Set: 4
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Re=
viewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Steffan =
Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailb=
ox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-Comment-Date: Tue, 22 Dec 2026 17:51:03 +0000
Gerrit-HasComments: No
Gerr=
it-Has-Labels: Yes

--2Y+871kBfXY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Steffan=
 Karger has posted comments on this change by R=C4=83zvan Cojocaru=2E</p><p=
>Patch set 4:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2180?usp=
=3Demail">change 2180</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2180?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I4b07dbc6ad1f29021e1be4766500f4d291bbadc6 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2180 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Steffan Kar=
ger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none"> Gerrit-=
CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razva=
nc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Comment-Date: Tue, 22 Dec 2026 17:51:03 +0000 </div>
<div s=
tyle=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"display:=
none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--2Y+871kBfXY=--


--===============5628617544199284350==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5628617544199284350==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5628617544199284350==--

