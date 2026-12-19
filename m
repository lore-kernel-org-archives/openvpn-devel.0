Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE83606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 12:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=RSiFehbg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DwIzYkMV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=DzYM+8Za;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=GANz7FhT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gFd6mDRYeUC8AnfsXc1LHKkpHEjzScKIPLSr71NJoxQ=; b=RSiFehbgX0tiMfDPZycreindUA
	3uW+PaIJ8rafiXWi7BqI8lT9nJh0aPgFrEHJpTer5DiJIR18RNavT9MknCOL5UwG/3BjuspPO5hbP
	Z7sHWrWm3f1m/l2m17kiDP6pjo7GhjZdB23zdniQ2lpBowfnuy0HSgLtWJII0XAAbPIg=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xetuj-000000004bI-2xZ8;
	Sat, 19 Dec 2026 12:51:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xetui-000000004b3-09WI
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 12:51:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=br0/LAcTfg2SDVG/1vawRzjJ/hqmUOmuDv7Sk31mb6c=; b=DwIzYkMVe1CnPnahpT6folhve7
 xndjALzWae1cauUDPHwCnyJj9KUVSLQrxOnFJIDEwzl06mBCoBsAcBTdaP3/Sw06ZeHHDRGEe46of
 Dy3zk6PnwDtUe08VAU3G2YP2/4oz6W+oY1zAmnbAUX/BVQHAxggphm3huAl7D6DxJt90=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=br0/LAcTfg2SDVG/1vawRzjJ/hqmUOmuDv7Sk31mb6c=; b=DzYM+8ZaWFx9pqUQHqjLCQ0MOz
 TIIWgCNGzc1esutn/wNDglqhBZAwoxU4tLL7jwrkKvWPPq6d4BYHndb2Vv3+E1r8lvOtePWvFPfjb
 oPIR/nFU3cJVif1gDnkgKPJ7IlRc+V4iKvxaFNwEFD/SNBnLH1Jdqsvhk80p8mAqqm8k=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xetug-000000005P0-2YiU for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 12:51:51 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso2270253f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 04:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797684704; x=1798289504; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=br0/LAcTfg2SDVG/1vawRzjJ/hqmUOmuDv7Sk31mb6c=;
 b=GANz7FhT/qTLxe/UtWJ4F+XCD+uCpSTHq864Ns1pqgj1wPY8ghABMpUqr7wAW31ag5
 2cQdK18mLV67HmWj8LwXTYACYzRJvrt7SxBZLQ/myZ/3j3RXQeXTdJbtR03nis+m1gAj
 4NfadAIeTVZ+EipE6Xl5ivPv3haLrm3i4eJetEhTqivQTLvlS++eItuLWJpMHOsVm/O3
 6TxxuB4dLQKTibp6mb0RzE54SAYcgyMP+z7KSz/xWCWmh+Ut9x3uMI3dXmtibEw7cZ8g
 8u14bhXQtHtcKcGXPDmPdvM+fLjTknzv1TP5wzjSYwp7oAxwvAk0xw4oe5FMzdggS4Vz
 tnyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797684704; x=1798289504;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=br0/LAcTfg2SDVG/1vawRzjJ/hqmUOmuDv7Sk31mb6c=;
 b=Tsknq9UtY+oTJ9hpn8xXfvskLWhaKejAInpeAduu+yKBvKtZs4f7Cou7u9YNFsCOdj
 x10KEYDtTl6AJJLUcg0e+A63TjR5ibKG1RxI8MbXavc01XixsuyYrGkEM/LGBNmnqlAP
 /iJy5sqhYHqFTIMYe8Ka/CUTeycpjSVQddqlipbZ3v1tfbKcvqv8Y6N17/Uw7Gco7iQo
 SAgZoasgfjpKTw9fPWm/WcOORYpgzhTfxhJDHbIEmT9TR6IuIiv0VKmp7OOjqTTnciPh
 uQy2KjhfEWZaRFkbtHgvOXLcM848zWU6CmendiPNJiQreXI1frYYKucqIV+sXjDOiK/E
 WocA==
X-Forwarded-Encrypted: i=1;
 AL+hErHqG6582kqtLc6QXkkiheNXsEcp26nab0XrD9RdCZx0bxBnX1e+1H0SbzpzTNcfkdxc0xW5zEzvYC2Kp8M+@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFWxZps/QeUDAx7KofZaqvnAH6k8SyO6kJE15OUqDdJ6QvTPcDF
 bULY6ep/0HSzeW64RkkAaaq17RpM0PSbf7xpXlcYiA6ha8DjiwYawFsdoNp3TrAHcnE3pEHdL/I
 iwO+Xc76SlY3tRINGygbdleYbQZFbrKiMAL7e3mPMfCitQpGiqPyaSf2IUPr0Lah7t88AV8o0qD
 08djsgmg==
X-Gm-Gg: AZFdTZchkDCjJXOjlA6whzmglRge3KvLWfa4xSy8e+Y3frVddquujXgRQv/SxQsQkpQ
 7XP3G5iyIKLAsNvg39r4ks1JJjakVvhdL93OdDW2UazweQo/TdBaAS80Bwo8fqVA86VaP6UpLmz
 IOCj5XwUqCTzqt1UE8Fw/wZQ2pPZR/MrWtK5NA270fSimtyc/BUfsFe/RXyqoqfmvlgV9H7MIQU
 qnQhqIt+sFB3LHAcOn8YupP3btOdDjtD6cqDZe5Al5oTDTPa8NuCTGQJaqrcwh0zPvuReDogJ4L
 YPdqU1Ve0rZuygQfzxMunaAmx6jItWkfUNBya2eTSyfGbaiw5W8bKXUYvW6UGPL73bqd+rrt1iB
 JpxbeCIkqhzEO304LwvDAkDl2S0rVieoJ1jcMjaAm4ZQXE4s9oIJfaPlHw6q2fJhM9YqLjkXRt4
 QOhJ0WBNRyZFsV1KGkKGpSFYF35HSUHWqhzMcGyKPb3KZl3ppZnnrPiyHeHixy6lrIjiBTtzXln
 FL8pfDtZv5uO2juD8TeQ7b3CRN0GQKY9mFOCqdAvROtHNSDHNvyenpVIEOgZWPsBD8HC4I7Vb6y
 DP2dZDmVDAzal9j+Pw5NQGDKBby0IUUw2yQyzC1qdzJ7zHhNdxx9I80ykPJHbJVMgIvmZCKDK5N
 hatwysHs23oP2rtFgy9oRiqWDK266K2O3HgLQahidy9X8p+nW2vlj+cSo/giWgG0IJYyhZ+IiNJ
 hLRe9fSnLanG059Gs5VN8qR4hzxSeaHniS4ELshwaDXCdGNq39V1U6RObyyUo=
X-Received: by 2002:a05:6000:144c:b0:4aa:874c:a1c7 with SMTP id
 ffacd0b85a97d-4eef7292d48mr2239458f8f.43.1797684703908; 
 Sat, 19 Dec 2026 04:51:43 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419ad1sm3644232f8f.27.2026.12.19.04.51.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 04:51:43 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 12:51:42 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: 65e5a79ef0ed9c6659a25b91310e75359f681360
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 12:51:42 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d139024e4928513d4db1e43f11cb8ef465d9d0d4-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xetug-000000005P0-2YiU
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Keep credential,
 key and config file contents out of stdio buffers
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
Content-Type: multipart/mixed; boundary="===============1325006570212435724=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1325006570212435724==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="ytZMDKLZRds="; charset=UTF-8

--ytZMDKLZRds=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

Gert Doe=
ring has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change subject: Keep crede=
ntial, key and config file contents out of stdio buffers
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review-1

(2=
 comments)

File src/openvpn/buffer=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2448/comment/a79e0ada_49fbb606?usp=3Demail :
PS2, Line 1429:     =
}
since we're not reading from a pipeline (where "you get the data in chunk=
s" would be something to be handled) I would just go for a single `read()` =
and be done with it=2E  The read(2) on FreeBSD states

```
     Upon succes=
sful completion, read(), readv(), pread() and preadv() return
     the numb=
er of bytes actually read and placed in the buffer=2E  The system
     guar=
antees to read the number of bytes requested if the descriptor
     referen=
ces a normal file that has that many bytes left before the end-of-
     fil=
e, but in no other case=2E
```


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2448/comment/42fc1db6_4053a225?usp=3Demail :
PS2, Line 1430:     if (read_=
size =3D=3D 0)
this should be `<=3D 0` then, and a `ssize_t`



-- 
To view=
, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail
To unsu=
bscribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: op=
envpn
Gerrit-Branch: master
Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae35=
7608fc780ac1
Gerrit-Change-Number: 2448
Gerrit-PatchSet: 2
Gerrit-Owner: Ha=
nsaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn=
@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Ger=
rit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openv=
pn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Hansae=
m Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rf=
c2549=2Eorg>
Gerrit-Comment-Date: Sat, 19 Dec 2026 12:51:42 +0000
Gerrit-Ha=
sComments: Yes
Gerrit-Has-Labels: Yes

--ytZMDKLZRds=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>Gert Doering has =
posted comments on this change by Hansaem Wi=2E</p><p>Patch set 2:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail">View Change</a></p><=
p>2 comments:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"m=
argin: 0; padding: 0;"><p>File src/openvpn/buffer=2Ec:</p><ul style=3D"list=
-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p=
 style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2448/comment/a79e0ada_49fbb606?usp=3Demail">Patch Set #2, Line 14=
29:</a> <code style=3D"font-family:monospace,monospace">    }</code></p><p =
class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">si=
nce we&#39;re not reading from a pipeline (where &quot;you get the data in =
chunks&quot; would be something to be handled) I would just go for a single=
 `read()` and be done with it=2E  The read(2) on FreeBSD states</p><pre cla=
ss=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-w=
rap;">```<br>     Upon successful completion, read(), readv(), pread() and =
preadv() return<br>     the number of bytes actually read and placed in the=
 buffer=2E  The system<br>     guarantees to read the number of bytes reque=
sted if the descriptor<br>     references a normal file that has that many =
bytes left before the end-of-<br>     file, but in no other case=2E<br>```<=
/pre></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-=
bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448/co=
mment/42fc1db6_4053a225?usp=3Demail">Patch Set #2, Line 1430:</a> <code sty=
le=3D"font-family:monospace,monospace">    if (read_size =3D=3D 0)</code></=
p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word=
;">this should be `&lt;=3D 0` then, and a `ssize_t`</p></li></ul></li></ul>=
<p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/244=
8?usp=3Demail">change 2448</a>=2E To unsubscribe, or for help writing mail =
filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dema=
il">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Email=
Message"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg=
/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2448?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chan=
ge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment=
 </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div st=
yle=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1 </div>
<di=
v style=3D"display:none"> Gerrit-Change-Number: 2448 </div>
<div style=3D"d=
isplay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit=
-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@g=
reenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"dis=
play:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Hansaem Wi=
 &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Comment-Date: Sat, 19 Dec 2026 12:51:42 +0000 </d=
iv>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--ytZMDKLZRds=--


--===============1325006570212435724==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1325006570212435724==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1325006570212435724==--

