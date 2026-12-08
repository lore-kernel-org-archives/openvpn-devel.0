Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 150C5606A339
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 00:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=dEmapwRQ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=YFIxt32D;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=XoPEn8VQ;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Va7Mx1cn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fp+YxNL+f+VAQCzfMMSqaA6NABOI9t7ii5M8M28RD60=; b=dEmapwRQM9cZmXbDUk+lxLgorJ
	FK2t0P2gCJWFBxoaa8mk6pFM6KbI8glAhH3Kgu9SMUclta/nWygZGgLWHmWU01S243W4BD+9GIyj9
	LpwqJJ+Fy7gfbdcRnDVv2flLrlCx0vp+jvCOylxmJh7Die4W1VkgirnT7pOMHsY2ryN0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xajWu-000000001h3-2M6j;
	Tue, 08 Dec 2026 00:58:04 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xajWs-000000001gn-1i6L
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 00:58:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+4F1PbN/lNCDBgaXENW2VaRb8FOqeUbTJXUGmrUBVTs=; b=YFIxt32DRG+Cb78MbIiQNSxN7T
 sErxIiN6wA+b4YeyZleQfHPLtjBAorCoGNQ/UfYoH7gKnoDg5cQsjrb/pP2Xuz/V9Hzxp8EqpC5VF
 Iq0Pp3PbeRSQW+Qea/T5HAdZKLEVvryg03faYKXMR0o3gbgJjy05uwegI3GZhjdiK50w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=+4F1PbN/lNCDBgaXENW2VaRb8FOqeUbTJXUGmrUBVTs=; b=XoPEn8VQd5w1fFmA9BgqxjzJMM
 IOLG0VutMNwc8QeVrqZxoVPuuh4W82sGuJlHP0IrWPYzdWbyB3+y0lpzrMWLYUs2VAmgmy8hq3cEc
 zSXDr12vvbWQUco8YNhnC7pFgvfA/GDeHLycsMiq0ENJ2dBSa6YoSbg8pX1z99JhAdV0=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xajWq-000000002is-3oGd for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 00:58:02 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4b467581b98so30501945e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 16:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796691474; x=1797296274; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+4F1PbN/lNCDBgaXENW2VaRb8FOqeUbTJXUGmrUBVTs=;
 b=Va7Mx1cn5ru0TJi4P+d20RyJ572qAShO0wpyY+tGQpSLJgnhbegwPXZfoNKfKEuldB
 l6Uwx9XcADrSTK6BzoUOrz7jZkyfhEjAN4+lzZ9JgdpW6tXVqR2SUx/F7wgZg2ZXXyLW
 Ws9cOiofDLHXLbY0grlsSYxPg4WUZHvHIZTCRQs3uMdqjul+arvWHl6B5smYURC/QOh0
 +Er+53FVpN0pQHIqfF0WLuArmrjvjWC1UJcrPeO3FwTFAFWvEaru8j6JFml9cs2o1MdR
 RbW0yb9SCPNUYr3G72Tiu2s7q6FKOL0PLnsMFetQfT4Nw3aDjjU1fQ+0T5jYYW5UcNvy
 NPcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796691474; x=1797296274;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+4F1PbN/lNCDBgaXENW2VaRb8FOqeUbTJXUGmrUBVTs=;
 b=TccEZGG1SAOF7MrHQiEsHpaQCmUPdpGL7ohCdK5LOoBlRkRwRkeRLkpC13TMk2DaLd
 XA85DSSI0/7T6tjco7OIbyXCsmEoM9K05BsCcvTGzb7zF3QjCeUilK5UNmv+D81PA4Bs
 iaZzdmvtsItY9Fz2OZOEdeaTD3e5GBTzGwDTqYYeL+cw2ghBeB9kmNg3oJ4S7khMlO6r
 HMu3RIKHnCKdI16HWW51/7LVeEjV/42+PApQzfkKtzllSBKhffEEBf5xveoqmloC+kax
 WrtJgNsVqHuvxSeIxMLPBTz+w+VBcDv3m/EvnBVUoQp91r6ORsxa4pu9HLsa0UQHrjCO
 6N7A==
X-Forwarded-Encrypted: i=1;
 AL+hErG9S0rXugjP3bx8bjK8c/g2agTIRbfIsR8D2PwPCtsxCVT2gDI0+XojRP8kU9BN93GZZ4dJkWM6Xw6cT8xz@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8CcB7pTlh43OPF/9GAKQyLqCjJJjPgpE9MqDAhzMnxrq3aSqQv
 VRfF7RoOjtX61p9XDv/v/hCp7W9JFDEYHk7BO6iyQTPEkC6dmEBruZ/Wzvt884BWgfpRHZ7Tnpb
 MJ77hRkHJh5KJmvf1KI07OOzoyPmtkt1Q6BJJBlD+xGPTZismNs7ITZj/Tl7wshg+FWaf
X-Gm-Gg: AZFdTZfAv6xBzBKSbIM0GxgmHfgx+94o631ahLD5N2LvFloVffJP7+h2cCq8lfiHHU8
 5/vhPdEEd9caqmwEV0+9EppP0cNQBXI9muT8fsD+Pn6Fssn+pX0rTl8aEpOOJPDPX8C8Qk2x1On
 yk/3ESDYouGZqKtCyIKfqvdj2nYp10KAUjAh+uARWIM9zfS9j17daavc4FkTQCe7zWtDJuZHAN2
 8kwEeCW9d6P38Aq0zW9ZfjC6IBet1stSWQPD5y0JvWUkxpeQKSabn9nlOkMGEw0wp54gHgWRHtS
 s1Oafy8Re8cvgzhbgt/jmoZ64RavwRRBY/McP5F1og1Kgm47Tz1Qz3i9bLw0gh3WCyovJJunvjW
 EPIMWA52drUUEXgJdF1MyxUxVBpMsN0OF7Uz4cS69XN6BpP/dj0IS00oPJNJdZu2TTnRQzzIfqi
 Yz4i9JrDurxwp4fgfAjzikQ5+dzO+hMQgi+PElTspw6ta9uZC91eJnMuXsOJkDs6Ecj51JnL3EH
 x65M0f0RPcYey4TN0J8M45obsOliY1kC4NNsXm8KpESp/U0KLkDa4DCX/bke6UvMI8apSPnizD+
 4UD2E5Gy8lAJCdNareI+I1hfJ3iXSkVq+tnMWqRpISWgXgVO943SGlD1ZUH2RCyLaeA0/5SeUVs
 JbVP4cRyCMjf4hUZh0qYMCmNBBLZ29PmPtAYONPCgj1X3Cp+zjlaBANLdvrIu4njJEU5XTro3ns
 c1xQHg4R81XLmJpg==
X-Received: by 2002:a05:600c:1f95:b0:4bb:6375:aa41 with SMTP id
 5b1f17b1804b1-4bbeb8f8b57mr245016065e9.27.1796691474187; 
 Mon, 07 Dec 2026 16:57:54 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06bd2e70sm27770275e9.8.2026.12.07.16.57.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 16:57:53 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 00:57:52 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
X-Gerrit-Change-Number: 2410
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2410?usp=email>
X-Gerrit-Commit: 2eafa9242c7f0b4b90b4e7e038098f2fd7489668
X-Gerrit-Comment-Date: Tue, 8 Dec 2026 00:57:52 +0000
In-Reply-To: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
References: <gerrit.1796571151000.I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84d9a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2NTcxMTUxMDAwLkk1YzJiM2QwZmYzYjlhOGJiYmZlNjA1YjI4MDViOWFmMTc4Yzg0ZDlhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f0b57b2a0bd1ceb329ccdaaab59b444e84b98905-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xajWq-000000002is-3oGd
Subject: [Openvpn-devel] [S] Change in openvpn[master]: configure: compile
 the hardening flag test with -c first
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Aravind O R \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: aravindor@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 gert@greenie.muc.de
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8489160843024937389=="
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8489160843024937389==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="NWlraDITugg="; charset=UTF-8

--NWlraDITugg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, openvpn-d=
evel=2E

Aravind O R has posted comments on this change by Aravind O R=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2410?usp=3Demail )

Change subj=
ect: configure: compile the hardening flag test with -c first
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2:

All buildb=
ot checks pass, including the macos-m1 builders=2E While this is open, the =
macos-15 GitHub Actions jobs on master keep failing, so a review would be a=
ppreciated=2E


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2410?usp=3Demail
To unsubscribe, or for help writing mail filters, visit=
 https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: c=
omment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5c2=
b3d0ff3b9a8bbbfe605b2805b9af178c84d9a
Gerrit-Change-Number: 2410
Gerrit-Pat=
chSet: 2
Gerrit-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer:=
 Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenhe=
ld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@greenie=2E=
muc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Ger=
rit-Reviewer: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerri=
t-Attention: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit=
-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Ger=
t Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Tue, 08 Dec 2026 0=
0:57:52 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: No

--NWlraDITugg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, openvpn-devel=2E </p>
<p>=
Aravind O R has posted comments on this change by Aravind O R=2E</p><p clas=
s=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">All bu=
ildbot checks pass, including the macos-m1 builders=2E While this is open, =
the macos-15 GitHub Actions jobs on master keep failing, so a review would =
be appreciated=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2410?usp=3Demail">View Change</a></p><ul style=3D"list-style: none; padd=
ing: 0;"></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2410?usp=3Demail">change 2410</a>=2E To unsubscribe, or for help=
 writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/sett=
ings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sche=
ma=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:=
//schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2410?usp=3Demail"/><meta itemprop=3D"name" conten=
t=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Messag=
eType: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn =
</div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: I5c2b3d0ff3b9a8bbbfe605b2805b9af178c84=
d9a </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2410 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank L=
ichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt=
; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue, 08 Dec 2026=
 00:57:52 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: No =
</div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></=
html>
--NWlraDITugg=--


--===============8489160843024937389==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8489160843024937389==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8489160843024937389==--

