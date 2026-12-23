Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF50D606A336
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=h7DOx6+Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CsdS3CRT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZvWw6o6D;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=ftBk77ps
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eWqqmM9fDO4ZvbWfIMvfcnsBW1piH0/jIu84TtC4rb8=; b=h7DOx6+Q7bd5fZt29Fz9YWKm/B
	kHx8jr/uLvFPv8n9JjQXJm7WiP5o/fjjHVS2H/ZwmkpTgdxwsEGltPDhqHeb0iVdQlJHCEJOFjStg
	H3SvAtoRl0DkUHoPJ756gRpK3ySXGRGCxUnRJNeIkgedL350tgl5q/rOmIkI1tyGFAFg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgGZK-000000000qb-03VU;
	Wed, 23 Dec 2026 07:15:26 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgGZ9-000000000qP-4AyF
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 07:15:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TcxZLJO4N8DnWC+9jrK0Sym1o3WSZmzryfUkCakJsz4=; b=CsdS3CRTHqMM5ghhGN7SRxgXky
 4sHOZA2+EcD6rB/yEwyrf8r9UpuWN7rgqXB2pU1m8l+EbAtmY07BTLtOLm16ps7YdV9bC8U+uyLWu
 a1KuVLYaF8Pv0Sa940U02pjgnMlO+h44W9BExQ9VvEHjAjHBnmyzsIff2lyOJQQtXyOw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TcxZLJO4N8DnWC+9jrK0Sym1o3WSZmzryfUkCakJsz4=; b=ZvWw6o6Do3M8Fl7c21FII2/sZ0
 nip0LLQs0LU0pS66/rGltQrXjTgOG2BefGeqliF/KlZrdcICoiIPy9zwvKNDEr9iKNfgLRdNPe8Fo
 L0WFyN/EpzyhB/bCKhKBGygEiBmArDc3HWeo9RcGRIuxYFdnaUDhQXTX4JxopsCNT5IQ=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgGZ5-000000003Np-3l4D for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 07:15:15 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4f06b3122d6so1026115f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 23:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798010105; x=1798614905; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TcxZLJO4N8DnWC+9jrK0Sym1o3WSZmzryfUkCakJsz4=;
 b=ftBk77pssXQ/BQnlrhprwMTE8lLHp9l4QVKOtSkzWEOAHRDLBjNEFXUcAV5yPhrmKA
 eiTX5MD08fM6niWYcsHJ4e/GLazd11QgpUFdOQXulVJMc3YhKsc/aMj6/eJm+hAxj8hu
 irMWAT9pn9ruJVRfckzFeD0iHS6UKd5a77/VOhRdPiCkNV9fUFLV57Jvmns0HDhaXR++
 +ldcZEqmVMRNdfC0wCWwn+ZoLweQ3bjbGi3cXEz6Cn+TWU4zLMzVyEyLPNT/I0at4eIY
 7Ls+55C01J9q0tkkAlvjjssbPeTifm8oNySjxyNT8+TawV7wNBzkjnujQ/tCDS4WcCMW
 xmIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798010105; x=1798614905;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=TcxZLJO4N8DnWC+9jrK0Sym1o3WSZmzryfUkCakJsz4=;
 b=lUEfbfbf3ibZOYlZwzX36Mu/wwRBfcId3p6OPN1f0Xduoy0yFVNqU+qUg0OfVicirF
 uzcXGxbuyl+GZEkt4mKBlMw/DTM4NArWI2ez1iTbct8MpgBYD0Kz+MJJvLsohWSFi/ws
 jcSWPLQr0obIphJ+NZR7NN09ARtdlEt9FOiiOrzoDBjYlv1dhfCjVhmIswx0/R8XiLBj
 RB+r7cfxR+fh22Y/5fKFik956A5sBGR3Fxm0lsM0TBFlcIDsLcJYsKiSyyJInvUgbb6p
 b+w7Rsx5TdT2ss/qkQOGNnyzoJhfDYLzeFWbOKjkQtXCZgPbetwHPjJ0pXwGVxxBek2J
 /lfg==
X-Forwarded-Encrypted: i=1;
 AL+hErFEQ7YgTM0YAVGj8XJN6YdgD/PSebFCf5NkjfmsPHhdeqLuu2KHZs0/RmYQ514yLvn4M9ZzdkDXVsBonf2+@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE11Q+iMifCFKsk3q7SjTF0pvWtzDN9KxqKSiy2P9D0Slp/bE3H
 8XZH3TSBxgzDLjzbo4zzMADNk32EOjrM1GXNgTfv82XkcAEnfeWAZy8149jw47ohvy9hJBawYOk
 b8goKtUQjCTUjes27hwDmrTjyNgEDPnX1dWTXb5qJRcByCNnJBgPF+TCAhv5ubVXTCvVW1qt9Mj
 fl7P/K8A==
X-Gm-Gg: AZFdTZcrh8cZREUInBAuzO+XmTzG0QOdK7Ezlga6dm75GZyjTyHmdyFTbKrIzrtIOGi
 Vt33bYXiRHiAWuB5kgLWQQmo0wgXjDqJUpPOGvVGlbAAZUZXMOZssL973nUlZnMR9cuj47TN9oJ
 cxSkAdWS2a2Lk7udiu4Ip8ylaFhNZgng/NZoUpxJXadFdUsdpMOL7KJMd/D8vgbY1zMnrRnR40B
 MV1uswUeR+TduOQ9dZdSjTNKndLwY4u64NVjZj3PUp6wvUE/CKIv58I9GIGUPPg0K9mWFdnkZH6
 V81v85zmSoc3vAz1qLPJJJQ1k2ND0PoP6Q4uMYuW2we/BGSswhuw9RF63gLYBUI+CpeDudpFCCC
 7LsEpDljYnL6DdMzYQmOqwJe9d94WMLitLKdYFEuwghw9pohrPX640v+G7dVsRvoFocVJu1mKq6
 Sh21oVPeIhclIFm0L7c/EMGHOcaNwa1UZqxXIE24LqYyxg/QxKMPhvzyGfLuNRc/O42dpvAH96w
 ZGCQgNcKk8sdJfRdX/Rul06w3iva348YoLiauTygF1nLcArNPcGXcSR2TB4g/D5BqGVv41o13oI
 0pw/g6qO8Y9B4Uu5oyYwV+I0GJ6VbZv/DX+A+cfE8YFiQfmIeY1JZq/LSPoep30QjQp2x+IUxHA
 yNbW0NW7Xcjh8Yavxu5R6gyD725Ez0xaVuLmMQqG7xYFT4LlFIKBIBIs3aGh2uIUiWJGheCQ3cK
 DSRs7m9YBHJCIpxbL8wOnMs/Ha0GjWyyRMzy/TuAw=
X-Received: by 2002:a05:6000:381:b0:4ed:43d3:56e6 with SMTP id
 ffacd0b85a97d-4f00dbfd84emr8785363f8f.29.1798010105055; 
 Tue, 22 Dec 2026 23:15:05 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efef94c775sm15825776f8f.31.2026.12.22.23.15.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 23:15:04 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 07:15:03 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
X-Gerrit-Change-Number: 2449
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2449?usp=email>
X-Gerrit-Commit: 9484b0b208450f2a793900452b8a020dc123076f
X-Gerrit-Comment-Date: Wed, 23 Dec 2026 07:15:03 +0000
In-Reply-To: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
References: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjEzMDAwLkllZjZjYjI3Zjc0NWFkZjEyNzg0N2JjMTk2NjczMmI3MDJiYTI2N2UzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5707f55b2fd1c07f4e49be353a7ef81da4fd4d7d-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xgGZ5-000000003Np-3l4D
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: env_set: Clear the
 temporary copies of an env value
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
Content-Type: multipart/mixed; boundary="===============0901169731624243794=="
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0901169731624243794==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="XNllIxGoF04="; charset=UTF-8

--XNllIxGoF04=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi, R=C4=83zvan=
 Cojocaru=2E

Gert Doering has posted comments on this change by Hansaem Wi=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail )

Change=
 subject: env_set: Clear the temporary copies of an env value
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 3: Code-Review=
+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=
=3Demail
To unsubscribe, or for help writing mail filters, visit https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ief6cb27f745adf=
127847bc1966732b702ba267e3
Gerrit-Change-Number: 2449
Gerrit-PatchSet: 3
Ge=
rrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-A=
ttention: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: R=C4=83zvan C=
ojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvp=
n@rfc2549=2Eorg>
Gerrit-Comment-Date: Wed, 23 Dec 2026 07:15:03 +0000
Gerri=
t-HasComments: No
Gerrit-Has-Labels: Yes

--XNllIxGoF04=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi, R=C4=83zvan Cojocaru=2E </p=
>
<p>Gert Doering has posted comments on this change by Hansaem Wi=2E</p><p=
>Patch set 3:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=
=3Demail">change 2449</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2449?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2449 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gree=
nie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Hansaem Wi=
 &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc254=
9=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Wed, 2=
3 Dec 2026 07:15:03 +0000 </div>
<div style=3D"display:none"> Gerrit-HasCom=
ments: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>=


</body></html>
--XNllIxGoF04=--


--===============0901169731624243794==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0901169731624243794==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0901169731624243794==--

