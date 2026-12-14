Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A591606A31D
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:13:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=b/FKuAla;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BN1+Fdey;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ati6fJ4v;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=B1eL5ubS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4s9glX8R58W4tknDREPHPm8SJsHpIm59wdOYPIyxPlY=; b=b/FKuAlasuGBojxuvt/8OSStVu
	8v4zBJAj/hBuaZ7O0CPr1EL+KjFXTiwmcPtsmRM8Xqdmzv43Eg1XYYCoAwB9UtVmR0u3s5Im7N7e5
	M0hblUBTnf50jxS2j73vdP4FZ7xnTnYED/VwA1KmivCaCMQ3DUwSZXPXxhtavHSkCxlw=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd9bm-0000000047H-3bg2;
	Mon, 14 Dec 2026 17:13:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd9bl-0000000047A-22GY
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 17:13:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1ReKnkRPuaaMVdY4oxrk6fsG06e321GwvtNk5rQRTsE=; b=BN1+Fdey2PsDEXDbiNixh7Q966
 06CVRqRHBmuu8vr/G+/lZ4rwydRVv8ZaWVmt9+reTtHUU6Pk5zuw9a7l1+eaYL8vm3BkptNjwEhnk
 X8bfCgB4jtRYm+8KGRsKpCpVRNZz2DCJO5ujD+8rUIy+G7nAGmrbsXpIijsTiRtIdwp8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1ReKnkRPuaaMVdY4oxrk6fsG06e321GwvtNk5rQRTsE=; b=ati6fJ4vGbOuSSFGA4co/gA5Ys
 AL8BHrkmwXtzN6qL7s9D5IHjY/czH7R8N5ldI6LuCbXrcDOPzaPMssbGH3d6H4ttoeoTKLjkVCH4o
 S6WAjoi9B5uffYOjSa+xwdQbh/dXdqhho0BOHZ+FSj2+McNf14WBTS5DmWHL3Ous0/T8=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd9bj-0000000088o-3E62 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 17:13:05 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so11389505e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 09:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797268377; x=1797873177; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1ReKnkRPuaaMVdY4oxrk6fsG06e321GwvtNk5rQRTsE=;
 b=B1eL5ubSIaLIUk8AoOGO78qlwvCDziFCiDS5C7WqO6Zck2A78T4mNlTYCOtDVSxIT0
 AoudiivU9cSzrGjRtlldCuolR8fKpFtgHzq17HBcXFkXZY9NmLLzsFCy7bBhFs+kQmcB
 lZu4qDlTnCaBWxd+d9kYTMJmqb1Es9fNw/nCGWQi+tR80QZ4O8IbQ47FqcmimNpXJFBL
 Y7/3hLU+b67CiaIeZN7oFkeRHb4fTUPYkW2FEMnUcdbWdtV3jnJd1Sjfm7kx2zIhOC60
 dFTOdZ74MZGXXLFeAiJLB4JleV+CihoStN6V1bSYHZHJUvmvLpPJ5MnTEKGPjMysopcg
 FRSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797268377; x=1797873177;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1ReKnkRPuaaMVdY4oxrk6fsG06e321GwvtNk5rQRTsE=;
 b=gdn+7MTc0KmE17EsH9eLAvXyq6hd5OyqlOtHFWtbre5BDDLuHcn+xo0RlCIKmvnHRh
 xhX2rk/LBqlzh5HxbgXiCPgH3+ptQWhE5fM68ihB8YysrT/WTKb5qLiWKgieFrj4L4Ld
 5Mt40bHoVq5jdhvHBf4CKWO4HdJXp/Beub4oXXFr6Z1ihcM+x3J8FJ8NG5fl+/lg3ZyO
 X/SDDBN2r9tcPVTuuphm2Im57wliXWEqQAu7CxkIQXuNoRDpHHSVvebXtpCNXiIzHdR1
 n6sXtopfuzRl5Fm3WMQFmbdkFQERouLIA71vDBbTkNaQc+mNafHwpSJhOqkcZBF1xRs2
 RGEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFZi56SDJ5XFXyDcW4CZOHvBt4eku88cEv2KIOzlwv72w92ij8hgLCsuuTyy+HgKNQRX7IBuprP3QeOM8fI@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/+y2l34GgRKvzE8nC4aKuighcKNvj1zw6pDgRwaq9Xlz5A1/XE
 6tubcgv61fOjYWG8EM6lf7saoOMLbGie70FlrQopcLYJKKcu85FyqKLaRLdmdYuCl+0461kqoc4
 VCYLDxN0o4CLD0vaO/XqsphrEKvcVzQyQkPdT75X48R9cLUbi6wVz4pjVf0pUE5dDvSLa
X-Gm-Gg: AZFdTZfL72Fwj5XeZJSHdQazvig1tXLFM7T/Qh6gZFVg/ch3VLSOWwsqEJskE4NTRTx
 AWiN5VGME9fZlUBXYHomRpyVUAr6HsLk6YauEGD+IHvY9j7jwlb8MYgT040iR/mg2lc25S+n7d4
 4vS/ib348i/eIDNw5AeDuIwtcuphyqGlIa5A0DfQwh0BzVZGF/qNgWZmyEai1mdji7/Kpsl5/7N
 Trhqxfz3/lITEqSz5zHw7/A4SreZO6BtrTXh0txOUNqGgg6poK9oZXhLp+79WtQK/TQ8sN7K6PH
 E+cdCPlWIlk+rviq9NWUNJQUYzGAUeVfXr8taj4CXQyMj9LOxscD9vA87xYRjm9ThTDhK10gp3W
 EkOUcHZ7BVIq4wGC+1WciA3pgB7Jpg53sG81ZAhOZjXfWB4kYTh6MAEE4hRqW0nbCtkZ41sQZlR
 I34Zn98N8dAm3oHAIv5exJaTkztZUDImN7SATQWPL52mnt6Hl5stmcmn3TMzCjV9ilM3Ui6cGGG
 zsMo0YcNjXOtJKkxLUIWrHHA4jN0c2PQpfxiUNQvu4e+OTq5TUYVgQeDZPJfkwUaH1ObUZPZGT/
 sXFAW2tRC3ibZzWqRIPIHsR6LBGPQCYN+7f7MmB37qevUigF7uhKaCgk9fvd4RT4tW1ypi2G2L8
 V8zU20vbISwJSxYH5Ou6SLc9u7n210QTyBCK2+3rA6uOlHz5GdEIIWfObfmT4b4SqEWOJ5i6Hbt
 KND4oFgbWEL3f3KKbpOk1h085qAbtoBeL6xdG+Mw==
X-Received: by 2002:a05:600d:6504:20b0:4bd:88c7:f604 with SMTP id
 5b1f17b1804b1-4bd88c7fb09mr21409955e9.24.1797268376722; 
 Mon, 14 Dec 2026 09:12:56 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8a721b08sm2175525e9.9.2026.12.14.09.12.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 09:12:56 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 17:12:55 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57
X-Gerrit-Change-Number: 2397
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2397?usp=email>
X-Gerrit-Commit: a50426c9b47359b89c672c79c33ae8535b51dcae
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 17:12:55 +0000
In-Reply-To: <gerrit.1796240098000.I5d5781c81fbea73833a9bd6196c583fa18973a57@gerrit.openvpn.net>
References: <gerrit.1796240098000.I5d5781c81fbea73833a9bd6196c583fa18973a57@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MjQwMDk4MDAwLkk1ZDU3ODFjODFmYmVhNzM4MzNhOWJkNjE5NmM1ODNmYTE4OTczYTU3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <185ee9dfb97f09ae1d1372869c5017e979be6ab8-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd9bj-0000000088o-3E62
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: ssl: don't report a
 missing string length as success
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
Content-Type: multipart/mixed; boundary="===============4932563138231899514=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4932563138231899514==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="MiTWxoi5fsE="; charset=UTF-8

--MiTWxoi5fsE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397?usp=3Demail )

Cha=
nge subject: ssl: don't report a missing string length as success
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Rev=
iew-1

(2 comments)

File src/openvpn/ssl=2Ec:

https://gerrit=2Eopenvpn=2E=
net/c/openvpn/+/2397/comment/b5116669_dbbee596?usp=3Demail :
PS1, Line 1901=
:  * buf will stay at the current position or position + 2=2E If the header=

I would clarify this whole paragraph a bit=2E "If the header itself cannot=
 be read, -1 is returned and the buffer stays at the current position=2E If=
 the length reported by the header is zero, zero is returned the buffer is =
at position + 2=2E If the length reported by the header is bigger than @p c=
apacity, \c -length is returned and the buffer is either at position + leng=
th or position + 2 (depending on whether @c length is also bigger than the =
length of the buffer)=2E"


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397=
/comment/9ee59518_bcd2e1e5?usp=3Demail :
PS1, Line 1912:     if (len < 1 ||=
 len > (int)capacity)
I would create a own case for `len =3D=3D 0`=2E `buf_=
advance` is a noop in that case and the `-len` is also confusing=2E



-- 
=
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397?usp=3Demail
=
To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eop=
envpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Projec=
t: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5d5781c81fbea73833a9bd6=
196c583fa18973a57
Gerrit-Change-Number: 2397
Gerrit-PatchSet: 1
Gerrit-Owne=
r: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@l=
ichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefor=
ge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Ge=
rrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Da=
te: Mon, 14 Dec 2026 17:12:55 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labe=
ls: Yes

--MiTWxoi5fsE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397?usp=3Dem=
ail">View Change</a></p><p>2 comments:</p><ul style=3D"list-style: none; pa=
dding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/ssl=2Ec=
:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; pa=
dding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2397/comment/b5116669_dbbee596?usp=3Demail"=
>Patch Set #1, Line 1901:</a> <code style=3D"font-family:monospace,monospac=
e"> * buf will stay at the current position or position + 2=2E If the heade=
r</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: =
break-word;">I would clarify this whole paragraph a bit=2E &quot;If the hea=
der itself cannot be read, -1 is returned and the buffer stays at the curre=
nt position=2E If the length reported by the header is zero, zero is return=
ed the buffer is at position + 2=2E If the length reported by the header is=
 bigger than @p capacity, \c -length is returned and the buffer is either a=
t position + length or position + 2 (depending on whether @c length is also=
 bigger than the length of the buffer)=2E&quot;</p></li><li style=3D"margin=
: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397/comment/9ee59518_bcd2e1e5?usp=
=3Demail">Patch Set #1, Line 1912:</a> <code style=3D"font-family:monospace=
,monospace">    if (len &lt; 1 || len &gt; (int)capacity)</code></p><p clas=
s=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">I woul=
d create a own case for `len =3D=3D 0`=2E `buf_advance` is a noop in that c=
ase and the `-len` is also confusing=2E</p></li></ul></li></ul><p>To view, =
visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2397?usp=3Demai=
l">change 2397</a>=2E To unsubscribe, or for help writing mail filters, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings=
</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><di=
v itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"=
><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2397?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div><=
/div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div=
 style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"displ=
ay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-=
Change-Id: I5d5781c81fbea73833a9bd6196c583fa18973a57 </div>
<div style=3D"d=
isplay:none"> Gerrit-Change-Number: 2397 </div>
<div style=3D"display:none"=
> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=
=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </=
div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;fr=
ank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mai=
lbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne S=
chwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none=
"> Gerrit-Comment-Date: Mon, 14 Dec 2026 17:12:55 +0000 </div>
<div style=
=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: Yes </div>

</body></html>
--MiTWxoi5fsE=--


--===============4932563138231899514==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4932563138231899514==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4932563138231899514==--

