Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4508606A683
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QBHKqAPn;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=R9vIAwyg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=h1kamO15;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AVHZ7mR+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JRRIeH+5m4SSHMuklj5Kqzf+JWZgJa6yl9/CC9Ts3C0=; b=QBHKqAPnEYKYJ6XyfKPrUZq8fL
	afBcKjnzQhP4cKoVw6en37zOiTkUo9CdxchtXaS53OR/d3tIABKuyInwQvvahQCdLKFHA31lum9hB
	drIsqfEfJ4t1KvFnV396WrJeyqcKDuJ4JDgpWpA3D4YI/88Ckd3LKC1Yrv+wCEDhkt/E=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiw5a-0000000077g-0GHF;
	Wed, 30 Dec 2026 15:59:46 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiw5Z-0000000077Z-0oWa
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 15:59:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UIdRnc5RTfZ3aAQyn2poQHES9j0MMy5CcO/b5KIhbbE=; b=R9vIAwygKXaytYUc4j5G910zkB
 jcfk72jDmQS6wALAChO8QilUg3s5O1aVTj26oNGP+u7gJykRhYJpOfTnC8GWtsbhYrH1SEZYDCUlP
 NkCMj6+ht5ruK4D/1nYzlqZSVz3O/EEE25VcId6fM9EfWPzv9u/XxpZp/cwPKSe3mbFs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UIdRnc5RTfZ3aAQyn2poQHES9j0MMy5CcO/b5KIhbbE=; b=h1kamO15PfedrqD1kKeXaxUD7e
 nCFrCAmhUaX2k4OtYOTIs1l1xaCimrNWTOQw8pOusY8dkDpnYHPvPaU3yRv0BV8rmygunwv4B5Hv8
 Rc2u1OEOdFI5aqVg4EM/nLYTva/TkUScWCRaaXsz87fgyOyrMTaMr7JrMlCGDV1i7mHE=;
Received: from mail-wr1-f45.google.com ([209.85.221.45])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiw5Y-000000004QQ-2Kb9 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 15:59:45 +0000
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so4635218f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 07:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798646378; x=1799251178; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=UIdRnc5RTfZ3aAQyn2poQHES9j0MMy5CcO/b5KIhbbE=;
 b=AVHZ7mR+i0Dx2/BT4WkJjeg2WghIhLR8na5LzTr7L6Fg2vn54Cf3SG3vzPuD2CVWTo
 3htfMPCly1vilm5SO1urlTfjMIb4KiOGrXAZKCjAMklL7bAp8MksP4U5m29KG4XmBGQt
 huKeL2qKAjRXA86wbEPg663JN84HaJOeVgh2lCnEbWvRXRIUT9oYO+6K7ta/+RCkhEpG
 /pSPuNmkOm018dm5TVDL4EcE7HTXvuK08eRtH72WUCASWF7xlntnJFqyYfMXfhcegjjz
 DwzUqcW1jl75QHbxkaMGoyUcR5ciYOtmG6w65V9bKuc7GrWk2euqfBvNtbVGfDgmjeKV
 7PWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798646378; x=1799251178;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UIdRnc5RTfZ3aAQyn2poQHES9j0MMy5CcO/b5KIhbbE=;
 b=WS4O3ELqcuZZ0jZi3y5sCgEuQcuDQzkLyGBIGT40LoFfwIhnsRRcF1qDECjde3dcxj
 L/V7xyzR/3qA9NQWyOzvnTsG7LOmL0rL6JraF39o3bzWgmUhRvXhF7TzUUSvgyFXClR3
 rrs1BiBlOtdXdv5Fjtve6P26VrLeA4475lcXkY2C2UMtUo2wEor68Smk/hJMzRXNUP4u
 1n/qShp/nVZtPuRkq3aXL9RzCpGHADNG2klsB9vXluU8ELYGAE7Xo7bJ5didjhegRqTx
 o2zi5vq5zReSekJkHncASqudEAtnZRVclIBMGiG8RSI4toGf9UWp3njcPfCYRvkfvBhZ
 Mrlg==
X-Forwarded-Encrypted: i=1;
 AL+hErEPJ/XtBv0IU/ehwNDg4D6ZA1WgAktQuPHRdzl0n6SJ/LriDAg5ZDDTf4EOEfYezdje9X3BfW2j9JUPYRZ7@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFlb0a9RmZzAgjatwasdLhuVfDtpp5CaiNw/LMXU515nVuXByz5
 CTFwUjRdTVnz7LmyNAbqhLTnmyi3M1Cj3JIVSH8iJSodQhLTRK7rouJrZfJk80IGIgcmGJWssQY
 mXOh/UP/pzTD1uk6Y2fABtgijEoQNEEhxxYgDaLDWPORkI79qc3wcxrmKmisVwRxw2YASItFeed
 OiUApb6g==
X-Gm-Gg: AZFdTZdQwlIT7g2xYzKDv4AOvAUFO4lko7weUpqlRNYbY5gQ5+PfaHzZqmWso6shrld
 ywAFLt4KFl6+Iyq5sAly5Q7Paj8PMM5EbVilzHfogIt4zX6VM59tHPOhXz6oVzeOeycsdokCcjv
 8jRDKwXe+YVf+rFW6pWfEdAptzqXGI1GMrtAhI6i5zIQWV6cxgF2WWsS4NgpFs+SB7cs9fpoRJs
 kwPaBk+6zah1GgET89j455OzdPo9n8pUboG0SIyfQjSC9J7IdkW+iIXVSm2UZ/0ls8V0qywJ23Z
 znm3oOCfjTRCbp+fqdFPySuTJXP4aHznNSAP6RDZrcgcGb3AH3sQridaVHkMmjbPMr7vEWMgwyh
 arhIOo7QWhGMowXcQ+/KgU9bqDNyxlMC0TPI1YxibHK11yNCSDhbvKmZGg2vn5uGLkNZy1kjQvh
 KDQFb+0Zn8zrd2Kw0dqnF4oYPb+vz2Xwx9O9qtUF8gqS+xLYaUAZ1OpBrFIyuF51/9VXnUGvIjE
 SMtdLGaV7U7r3No0ClxtN6Q2yV6013Zo5qL4qrPZ3FpmX0mzIZtokI8FKEwDAU2bTR9RJDbNTC7
 tfhxSOPI4ejnJEzyT0qejQg+07zy8Ebnkrt2jxOGLJrQ+Bd26ei8XiwTq8H272XRM6zXH8o9TMV
 15wxBay8wsMAGcE5SQd5dEc1JTvgwTQeX2GhuK/m5QhP3mMeHxXwETL3oGynE7LT4bhCmmQ2bkM
 m7Tk6YJCELWjbeYPZMb617bKHVQ6vUo9tCxFHjMjA=
X-Received: by 2002:a05:6000:25ca:b0:4f1:5493:5cc5 with SMTP id
 ffacd0b85a97d-4f15493601emr27428343f8f.46.1798646377828; 
 Wed, 30 Dec 2026 07:59:37 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134464036sm51872933f8f.10.2026.12.30.07.59.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 07:59:37 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 15:59:36 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb
X-Gerrit-Change-Number: 2513
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2513?usp=email>
X-Gerrit-Commit: ae607426be58f59edcceced01f8c9950a1e66d28
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 15:59:36 +0000
In-Reply-To: <gerrit.1798639605000.Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb@gerrit.openvpn.net>
References: <gerrit.1798639605000.Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjM5NjA1MDAwLkljYTdiZjZiMDYxNDVhMmZiOTQ0YWU2ZWI0MDc0MTYxMWQ2MGUyZmZiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3de00176db694c32d05d7db05ad6460828de9a86-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xiw5Y-000000004QQ-2Kb9
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Add a security
 policy and threat model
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
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1930511107990422106=="
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1930511107990422106==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="zEuRF1mfhfA="; charset=UTF-8

--zEuRF1mfhfA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, R=C4=83zv=
an Cojocaru=2E

Steffan Karger has posted comments on this change by Steffa=
n Karger=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3Demail )=


Change subject: Add a security policy and threat model
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(3 comments)

Co=
mmit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513/comment/d89b=
243a_88b0f54b?usp=3Demail :
PS1, Line 21: Change-Id: Ica7bf6b06145a2fb944ae=
6eb40741611d60e2ffb
> I think this is missing a Signed-off-by?
Oops, fixed=
=2E


File THREAT_MODEL=2Emd:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
513/comment/fabf4db2_80d68a9b?usp=3Demail :
PS1, Line 27: * crash a client =
or server
> Are hangs and resource exhaustion included in / implied by this=
?
They should, fixed!


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513/com=
ment/190b106c_8c3bfea2?usp=3Demail :
PS1, Line 85: the interactive service =
on Windows=2E
> Should we add "or disrupt the connections of other users"? =
Local DoS is not covered, I think - or ma [=E2=80=A6]
Yeah, that makes sens=
e=2E Fixed=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2513?usp=3Demail
To unsubscribe, or for help writing mail filters, visi=
t https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: =
comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ica=
7bf6b06145a2fb944ae6eb40741611d60e2ffb
Gerrit-Change-Number: 2513
Gerrit-Pa=
tchSet: 1
Gerrit-Owner: Steffan Karger <steffan@karger=2Eme>
Gerrit-Reviewe=
r: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering =
<gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@ma=
ilbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-=
Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert=
 Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Wed, 30 Dec 2026 15=
:59:36 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply=
-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--zEuRF1mfhfA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, R=C4=83zvan Cojocaru=2E <=
/p>
<p>Steffan Karger has posted comments on this change by Steffan Karger=
=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3D=
email">View Change</a></p><p>3 comments:</p><ul style=3D"list-style: none; =
padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul=
 style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0=
 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2513/comment/d89b243a_88b0f54b?usp=3Demail">Patch S=
et #1, Line 21:</a> <code style=3D"font-family:monospace,monospace">Change-=
Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb</code></p><p><blockquote styl=
e=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">I think=
 this is missing a Signed-off-by?</blockquote></p><p class=3D"blocks" style=
=3D"white-space: pre-wrap; word-wrap: break-word;">Oops, fixed=2E</p></li><=
/ul></li><li style=3D"margin: 0; padding: 0;"><p>File THREAT_MODEL=2Emd:</p=
><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; paddin=
g: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2513/comment/fabf4db2_80d68a9b?usp=3Demail">Pa=
tch Set #1, Line 27:</a> <code style=3D"font-family:monospace,monospace">* =
crash a client or server</code></p><p><blockquote style=3D"border-left: 1px=
 solid #aaa; margin: 10px 0; padding: 0 10px;">Are hangs and resource exhau=
stion included in / implied by this?</blockquote></p><p class=3D"blocks" st=
yle=3D"white-space: pre-wrap; word-wrap: break-word;">They should, fixed!</=
p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bot=
tom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513/comme=
nt/190b106c_8c3bfea2?usp=3Demail">Patch Set #1, Line 85:</a> <code style=3D=
"font-family:monospace,monospace">the interactive service on Windows=2E</co=
de></p><p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0;=
 padding: 0 10px;">Should we add &quot;or disrupt the connections of other =
users&quot;? Local DoS is not covered, I think - or ma [=E2=80=A6]</blockqu=
ote></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: brea=
k-word;">Yeah, that makes sense=2E Fixed=2E</p></li></ul></li></ul><p>To vi=
ew, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3D=
email">change 2513</a>=2E To unsubscribe, or for help writing mail filters,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">sett=
ings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"=
><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAct=
ion"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2513?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></d=
iv></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
=
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"d=
isplay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ger=
rit-Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2513 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@green=
ie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=
=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Coj=
ocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Ger=
rit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div =
style=3D"display:none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Em=
uc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Wed, 3=
0 Dec 2026 15:59:36 +0000 </div>
<div style=3D"display:none"> Gerrit-HasCom=
ments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>=

<div style=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan Cojocaru &lt=
;razvanc@mailbox=2Eorg&gt; </div>

</body></html>
--zEuRF1mfhfA=--


--===============1930511107990422106==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1930511107990422106==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1930511107990422106==--

