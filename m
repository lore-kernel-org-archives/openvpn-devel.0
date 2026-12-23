Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D719A606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JZyHabK0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=l4FNP6tg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GHELpSo/;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=WxRzGZr4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R5/4qPrTaWypCPk9G0B3PKM6cLTPa3YLR/GXt6S6Pf0=; b=JZyHabK0iTilqMf5tTGQuBbFzg
	DIzds9eopXXRNabxvQZgzn17pRSXloFWb6UqYIgQhnug06Bz8qXlAiVBKNZGxSOWbOKr8ACjeuZgM
	1+ZHHXT5SXL7nGuk9u7uxTLEDe4MBrpwvh2Dm0OAB2+cjueGVagGJ6QKDzQ8nJg6kCCo=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xgOWC-000000004Tk-1etM;
	Wed, 23 Dec 2026 15:44:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xgOWA-000000004TT-1Mip
 for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 15:44:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dRcqwa54l7uXCaJtasgJ/gofGyqQozO4aJ70ZLRsUKw=; b=l4FNP6tgUrjMrJmsprt2vaTObf
 pbYMGeqfCd9OOh9tYKRBNk8LOV7o9KheL56ICZzn69PH4XEOvsgAHaTw2szkl0ODYCu2IQFAgxBUo
 JyeQ1WwkASe6ERT7cNy3vNAnLlDoZWnWRXrDX7GzG/JLnXIjDzuw2k5ugpwLtmrC2FvY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dRcqwa54l7uXCaJtasgJ/gofGyqQozO4aJ70ZLRsUKw=; b=GHELpSo/vE9lXJBYSMIZV3wTjC
 cUhS6FJobqvre7QXIG32O564JNDQSZ2+2GDRfI8apo6QxdgYKNvxs1boBIVbmrGbrJOzZ9RBRblKP
 Fim3MUWHAV6rcguKaC7vXvd2MvTLY7kcpLOPdEFuqM8xp7UIzNhtIJhIgA3mDJ25nWAo=;
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xgOW8-00000000089-2yEP for openvpn-devel@lists.sourceforge.net;
 Wed, 23 Dec 2026 15:44:42 +0000
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4f14c448f17so176900f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 23 Dec 2026 07:44:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798040674; x=1798645474; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dRcqwa54l7uXCaJtasgJ/gofGyqQozO4aJ70ZLRsUKw=;
 b=WxRzGZr4SNEFk4ORStHQBbbtlLMiewOZKwcKqGfPemzgL3Aqie4Ft0XISiL3WnJwfB
 1Xgm7M4Z4LhYWhiBJBojOt0i7yf3TynZKCmNZ/jseV7uifiGNhYfKYvwCu0HUR4yw2Cn
 9/4WFejRIWrw8a+WM5tqqBmX1wn1ODEAuGII8WNspUuuOqzgN7F/WZzxmrap9Rxp3E9z
 J+UfGdEXVuCuIur12Tncz2eD30O4fELkzFSs4JIS2gaL2MtdJTsnjDXeNCTvSPISI2xl
 roKu92eBqTQ0sFMpUsAqJfbv3mIdltXdMTns0dScOrWrb9COUzcvkZwgJ8iguYA8hwat
 xEHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798040674; x=1798645474;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=dRcqwa54l7uXCaJtasgJ/gofGyqQozO4aJ70ZLRsUKw=;
 b=0E1GTj3NKilei3RnKcCVo3YdMZaNhHHkJuj8exOt3ZSa72epSCtp0YMa+WKtbibju/
 i1M09eJGVoEvJvcp8T4CuHqbpCgoroUK5/t9p2bX+YY14QY98EcUkfOQjlmRPKnZ+Uem
 oe9U8w9WKq1KxtzxMnnEMNNKyq2IGnQDZRR5HKXcQyhgGsEKn7usMl5xTnipWTyw2aKb
 54huKRSCqAsHXRdwFnMme18FQPKrrxbixQVJOIVKBrsjivEHw1xmnzkWMoWABIjK43Mb
 z+32AcFfEBv8aPQ3B6V9s9iLr+rFfvsFptJo8w5gVX1nmvzMxNNLaIGIuXsRkdiFYgkd
 Roxw==
X-Forwarded-Encrypted: i=1;
 AL+hErFtNxb97P0YUICYI2Rx3Ehla+/XGpz6g29ltE49UYAE0zkmr8jmpWVnDjcqWVxuBHP5IIlsERKHpCkJ1Wy1@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFU/7Xib828liGKoYzc9vyoj8X1GMU6co6I2mKlIOMaEfzIXzRn
 EGK/s/QnnJgvd8f5o06bQHEIIIlIv3Qc9waT24r4o+nW/gPB0ZYLVRVqqmSSr0a2rcKtTC6ELA4
 hAtJBlcOYmKVKzBS4Pw5YLebX30VePWD0AW97ZRC2ftdK/aYiJiD/mM7IaRFFdkgETjSJH6/qgv
 rtyn2EMQ==
X-Gm-Gg: AZFdTZcEZqFCpk9bQWCIEq+kq76kZZM0SCPNwMsfp9BnwR8aimgdlnHfBw93bXTu4+Z
 PcsnMGdsBqxIVO3/r6VWnyrqCW32Qx12aq4y+Rv07RehHbB6yaKyW2WbREKM+cyRbPDY2xP5xaR
 D5pRAiKy/a18dUInVM0NODeroEewCYz3CbS24kT/WcGl4ConcasXXsU1+DFvvYDtCJgTOa8AcGM
 hSsWPcp/hvyK4TLxPUf9g2ynlQbHIdXTCrBSfm54mJhnPqHn1prIhfowBxHAzDc8fZunBNJ8acC
 icQfxPgR9c7W8NqZGZQRrcOU8+TqgIb6eT8RYSzFkr4jpoy37zjzxk38krJO7TMffQuDs/rs2kb
 sdAW5ZnBp+hEnbgxxTizb+ioreNwBdlyzkLO3GerqtzrzO31gjlkx0vJWdnTOSTTPACHHxZjqYh
 vuDTQD7CBKm9c/40nq4ZQxRQdzwDv8Mn+j4JN3lb9ZXqgKz/1lFfm2ylJao+DRqV7OgSM9SeksF
 XdLWw6MdFW6i9iv12C5KdhWDuMcqLNtxRyzKZiGluerAiO6t9cqpxNrYxA7UUAvK0Lnzz1Ofr6E
 vbell8JoHWilGJnPvIegJ9KlDgQHOh3vjP+e076gM7UXNCt4KsFJCBg/5zJcpvwpnjTqADfz3kj
 WHNuDFOToSgmRFy1traxfJ/CkTaRCJCb+gQxMEUJlFbocnmOwC5RT7oP4n+nZ/TtqKEmO+T3LjA
 fe5A8EMGSTtbffPwGFJw1T1Pbi8yRQWen+b0+H97A=
X-Received: by 2002:a5d:5f46:0:b0:4ef:fa1b:df1c with SMTP id
 ffacd0b85a97d-4effe8b9780mr11839063f8f.5.1798040673899; 
 Wed, 23 Dec 2026 07:44:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm21784551f8f.42.2026.12.23.07.44.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:44:33 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 23 Dec 2026 15:44:32 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
X-Gerrit-Change-Number: 2472
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2472?usp=email>
X-Gerrit-Commit: 6786b2dd759ca5ff073ba8d2c277df30f32df9bc
X-Gerrit-Comment-Date: Wed, 23 Dec 2026 15:44:32 +0000
In-Reply-To: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
References: <gerrit.1798034210000.I3d668246c908d3fac645da3ba3a69d5c612a1ea4@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MDM0MjEwMDAwLkkzZDY2ODI0NmM5MDhkM2ZhYzY0NWRhM2JhM2E2OWQ1YzYxMmExZWE0QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <8f1ff7c9aad3771be6529aafb5febdbc54e8deba-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xgOW8-00000000089-2yEP
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Fix argv_printf
 parameters to correctly use unsigned for netbits
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============6547543897702015766=="
X-Spam-Status: No, score=-3.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6547543897702015766==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1mmfrE4Cc2o="; charset=UTF-8

--1mmfrE4Cc2o=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Gert Doering, R=C4=83zvan Cojocaru=2E=


Arne Schwabe has posted comments on this change by Arne Schwabe=2E ( http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail )

Change subject: =
Fix argv_printf parameters to correctly use unsigned for netbits
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 4:

(2 comm=
ents)

Commit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472/com=
ment/ec1eb487_8bcd5796?usp=3Demail :
PS2, Line 10: using %d instead %u for =
unsigned parameters=2E
> Typo remains: "instead %u" -> "instead of %u"=2E
D=
one


File src/openvpn/route=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2472/comment/15b13f17_e832f076?usp=3Demail :
PS2, Line 1906:            =
     gateway, r6->netbits);
> This also needs changing "%d" to "%u"=2E It's=
 the only remaining place I can see=2E
Done



-- 
To view, visit https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail
To unsubscribe, or for h=
elp writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4
Gerrit=
-Change-Number: 2472
Gerrit-PatchSet: 4
Gerrit-Owner: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede=
>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: =
openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=
=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Gert Doering =
<gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Wed, 23 Dec 2026 15:44:32 +0=
000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: R=C4=
=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--1mmfrE4Cc2o=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Gert Doering, R=C4=83zvan Cojocaru=2E </p>
<p>Arne Sc=
hwabe has posted comments on this change by Arne Schwabe=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=3Demail">View Chang=
e</a></p><p>2 comments:</p><ul style=3D"list-style: none; padding: 0;"><li =
style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=3D"list-st=
yle: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p st=
yle=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2472/comment/ec1eb487_8bcd5796?usp=3Demail">Patch Set #2, Line 10:</=
a> <code style=3D"font-family:monospace,monospace">using %d instead %u for =
unsigned parameters=2E</code></p><p><blockquote style=3D"border-left: 1px s=
olid #aaa; margin: 10px 0; padding: 0 10px;">Typo remains: &quot;instead %u=
&quot; -&gt; &quot;instead of %u&quot;=2E</blockquote></p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li></u=
l></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/route=2Ec:<=
/p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padd=
ing: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2472/comment/15b13f17_e832f076?usp=3Demail">P=
atch Set #2, Line 1906:</a> <code style=3D"font-family:monospace,monospace"=
>                gateway, r6-&gt;netbits);</code></p><p><blockquote style=
=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">This als=
o needs changing &quot;%d&quot; to &quot;%u&quot;=2E It&#39;s the only rema=
ining place I can see=2E</blockquote></p><p class=3D"blocks" style=3D"white=
-space: pre-wrap; word-wrap: break-word;">Done</p></li></ul></li></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2472?usp=
=3Demail">change 2472</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2472?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I3d668246c908d3fac645da3ba3a69d5c612a1ea4 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2472 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru =
&lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC=
: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc=
@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ge=
rt Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Comment-Date: Wed, 23 Dec 2026 15:44:32 +0000 </div>
<div style=
=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Comment-In-Re=
ply-To: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>

</body><=
/html>
--1mmfrE4Cc2o=--


--===============6547543897702015766==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6547543897702015766==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6547543897702015766==--

