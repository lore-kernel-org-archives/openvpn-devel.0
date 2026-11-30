Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C915606A68C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fk/YpQyd;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ij6rQKfq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UVug6Ufx;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aIJFJCIy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=69A6lvRMmKMpwJFgvNhWvMgkR3xGhDH3z9AhITdFn9I=; b=fk/YpQydl1ITN6C7UabdS8cdo8
	TTi1izmmmMw8TbwKcXfrN/szbzffm7jBkpmmdewQuc/zCG8hDSa19JjkwnP90l93Y4z3W3XenyMpH
	v7x7HTA40itzGKod/iIez+E5ss/bFdlX09v6leH1PClLZnV4zULfcOb6k48+SWP66gA8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXxhy-000000001A9-1NHH;
	Mon, 30 Nov 2026 09:30:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXxhx-00000000198-02mF
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:30:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=h8xCBSdK2U98KjiDrF35bGHTjDKY4yWnQi4/PHiZ2MY=; b=ij6rQKfq4lhW2Qf5B0qKLw9wy8
 ahP3u8EKEx1/2vLidKQBytFfDkJB35XvP1DP3C1GwY740SfW2t8cdCIwwdYfCNCkmPH3kYTrPy5tk
 A8Z49E4BVbat8qIhUp5ixq7txzNmeJVbtoflPpN+ZR5VcFLFgmFPIUp9+bWewtsgIBp8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=h8xCBSdK2U98KjiDrF35bGHTjDKY4yWnQi4/PHiZ2MY=; b=UVug6Ufx6wYOX9qj9z+84j74mw
 9mkVYYeSMuBIebWClzS86SRvX1lMeJWgphe3GnRG/x1vMdAG+j9TxU3kuelJ2r3OaSc0qqWG0rPng
 rv6FkSjRICRL/GD3DA0NahuxzcFKk+kXpZbT+my9BUUIsUxbvoBa8A91RHJBt6b9uB10=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXxhv-0000000074Q-1ZRI for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 09:30:00 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so6307427f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 01:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796030993; x=1796635793; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=h8xCBSdK2U98KjiDrF35bGHTjDKY4yWnQi4/PHiZ2MY=;
 b=aIJFJCIyYOU0/4BsKvuKK1lPatbM5UtVsBKMDS21TfwVTiab8XnCtWQKNhxdkpFtYH
 GJivMU7+6hI1Uz3afa98MFMX0lExgN46TntyW4AefEwVn9TEfirMiTC0Xb93ILM6MHVr
 qVWeJpFKLmDbbslLdPUvWrYMUkpleLBlPi9faj/0lpsonwegaR6JJENJ1pnBbwRJuk/S
 p3WWeZJf6D3CjBUadDhaM/nYqcZhEacPw+/9aAdCy4MkDX04yEWCiU61niODgqZbV6yG
 SC8skp9knGSm6K/yIsB1OrKHv0fLRh2TcAV4fmbbtgJhOEZ9BPiP8iMwhbp8mDRPHP9z
 1F5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796030993; x=1796635793;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=h8xCBSdK2U98KjiDrF35bGHTjDKY4yWnQi4/PHiZ2MY=;
 b=NQo2NPh3zFSu3L4Im8vrZAQ8ECp1315FxPOIZMtKV/m0lOq2fvaXvoo1KVoJR9Gexu
 cwKsOhgyLLrBWjr6qeHatuyiwrkMedkFkM4kHr0v0KtEWEaVr2aUmC0g+hzjvqXvyucV
 kCSs61ZnZOcarEKLXBtm6H9c9cWrqtiHbyPol5auC9Ji2yqZvUBxdq4+iAcHQOISkYpA
 mD+idUa6EMYbJENLnW54Kt6JsIcd78LfLOF42PE4luJri+omIEyGofbJymLR4JhFuFW1
 6kywujOw8Hj8OVi9vt/cDs0nv5jzw6yx0IzEUUGjRN938AomTeKdpuuAeJKMMMlLonno
 nUDg==
X-Forwarded-Encrypted: i=1;
 AL+hErFJy3Jp3TU2ZiXvz2uJn0uTRtatI4rLtaXRNIyPofURWuLpAma/ItI5e6BEC3sIMEp+W2wSVY9JBq2/j8SR@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+ZNs2ey1UYgMCu4YekSy4vZgkXO6K4MK9olNTuPZ0igpliZpG7
 PquKCATweNVt5Y+hE7Q7W13o8iPGOGkyZc2BUcpp2RdQ1UTiHyrM/eXRDm5XFZCY+iRn09wjPqD
 cZVLRdEYNxMlTpqC3ebd+YhBvoDdARzMg74x85xJU7AUU3yJEKuPSYvQ3WmX2HBJEdOheMqoznN
 UkzEFJkA==
X-Gm-Gg: AZFdTZdwGuxfFXpC2qOfZZAqewB7dpU0TQqRLd6xlF87usaZxXi1VCi67PjI7oPIlra
 wkE8UC0MHUdX5qgcZc8MUbVe9vAaFk4fwRU/wrpvis9Bw0jdsSkb0x3uyTex0wxpFIptWHW9phB
 +g+pFOMe8XzJDSoBwykDPeTiXljrtwJIMmRmAEYsouPlBxlpQEz/IbVo5EenPb8FJit/MHJoZIA
 EjEIUQ5z6dgdHvvno+RJkHNE4mk+SpSPJMlye76mNhoSODw5H/ezu7Lu69yxzZ/Crg8EqEdf/DK
 BAPFUb7Bzs8OrqON3Zoik7bfCKm66w06cCLm7JJTT+CWmBKOylzMVn61nqE9QCLTfNd1AKFxU+h
 aBvNdcOBxx+lsPFaMLKpYK+2TUMdTwFvWUSK4cf7xghoJilzO9n+XWj0yB0tgy5Yt4gAwbWHqbN
 n+X/fiJ9UDoI4ql1Z6AcE56r9OV3rZD8UX7BZyJTQdVNrKmQT1/SvQpsLgjGIyRa4QndLUiNou/
 31cUq7qFCl4dsEcctdPEDEdXCq9sdGC0bpD30/oXjehCJnVXGsS5gnqkI+7KOThw7LKDpi2Damn
 s2SC7SNmW3t1eI5FGj82mT9TqWW317OMrwZhXR2/YgGAT4+2JqycQzY8RfQFUgttorTMCoc4LRs
 JG2TUgCoHEO8lKEYkDHuyWFZfYe0Q4hoJs+l5fYHPqSbSHsLE3SYcKre5XdUIIfPUO0sWGz+UbF
 FCvZRYMOAC44qmbOI=
X-Received: by 2002:a05:600c:3547:b0:4a1:c27d:e1a8 with SMTP id
 5b1f17b1804b1-4bb8880b88fmr650984785e9.10.1796030992698; 
 Mon, 30 Nov 2026 01:29:52 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906635c7sm609528465e9.2.2026.11.30.01.29.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 01:29:52 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 09:29:51 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: abandon
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Id795de7dfe1324fb00660b6f8a9043732aa3e84c
X-Gerrit-Change-Number: 2356
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2356?usp=email>
X-Gerrit-Commit: 5d44028e7b241ed169c882c9022c31e997143591
In-Reply-To: <gerrit.1795704131000.Id795de7dfe1324fb00660b6f8a9043732aa3e84c@gerrit.openvpn.net>
References: <gerrit.1795704131000.Id795de7dfe1324fb00660b6f8a9043732aa3e84c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1NzA0MTMxMDAwLklkNzk1ZGU3ZGZlMTMyNGZiMDA2NjBiNmY4YTkwNDM3MzJhYTNlODRjQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b495fd1bc7b5414ae0fb091580418e5057b8f843-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xXxhv-0000000074Q-1ZRI
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpnserv: report
 pipe creation errors where they happen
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
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net,
 gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5427156651405612235=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5427156651405612235==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ES9sUTPZV9U="; charset=UTF-8

--ES9sUTPZV9U=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

R=C4=83zvan Cojocaru has abandoned this change=2E ( https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2356?usp=3Demail )

Change subject: openvpnserv: report=
 pipe creation errors where they happen
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Abandoned

Superseded by 881ad81b, which logs=
 the error before LocalFree() and makes it the exit code=2E

The error code=
 was already preserved across CloseHandleEx()=2E What's left is only distin=
ct messages for the first vs=2E later pipe instances, which isn't worth the=
 rewrite=2E
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
356?usp=3Demail
To unsubscribe, or for help writing mail filters, visit htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: aband=
on
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Id795de7=
dfe1324fb00660b6f8a9043732aa3e84c
Gerrit-Change-Number: 2356
Gerrit-PatchSe=
t: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Revi=
ewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doeri=
ng <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Heiko Hund <heiko@ist=2Eeigen=
tlich=2Enet>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>

--ES9sUTPZV9U=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>R=C4=83zvan Cojoc=
aru <strong>abandoned</strong> this change=2E</p><p><a href=3D"https://gerr=
it=2Eopenvpn=2Enet/c/openvpn/+/2356?usp=3Demail">View Change</a></p><div st=
yle=3D"white-space:pre-wrap">Abandoned

Superseded by 881ad81b, which logs =
the error before LocalFree() and makes it the exit code=2E

The error code =
was already preserved across CloseHandleEx()=2E What&#39;s left is only dis=
tinct messages for the first vs=2E later pipe instances, which isn&#39;t wo=
rth the rewrite=2E</div><p>To view, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2356?usp=3Demail">change 2356</a>=2E To unsubscribe, o=
r for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2356?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: abandon </div>
<div style=3D"display:none"> Gerrit-Projec=
t: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>=

<div style=3D"display:none"> Gerrit-Change-Id: Id795de7dfe1324fb00660b6f8a=
9043732aa3e84c </div>
<div style=3D"display:none"> Gerrit-Change-Number: 23=
56 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=
=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Heiko Hund &lt;heiko@ist=2Eeigentlich=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt=
;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--ES9sUTPZV9U=--


--===============5427156651405612235==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5427156651405612235==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5427156651405612235==--

