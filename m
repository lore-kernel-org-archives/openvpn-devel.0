Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669C3606A31A
	for <openvpn-devel@archiver.kernel.org>; Mon, 21 Dec 2026 21:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LJNQV7bl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AVuJ1//u;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FBlHGvG9;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=AvVoz9HJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QgOY/8MemXV1+mbj0/8R2OBQRtoVuopmVPavDGfrwIs=; b=LJNQV7bly1pdxk3uJj+UL7TmSl
	hyYbEYh/COGnRY0o39Lmz7K5Wl4lrA3YkYxcxC03sLvn9b2H4VaBJAyHopwXKd6OFP0VCxCcTjQuy
	4XmAmUIeuG8UFiIp0r89bD++COg9Qq1a5difK9Bfg39UQsQGzwTUDUTb30q7QKbit/y4=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xflGY-000000008VJ-1sa3;
	Mon, 21 Dec 2026 21:49:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xflGX-000000008VC-1Y0Y
 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 21:49:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=c+Uy5qXMqh4Cl83VXnqilNdRfp2VcUq7mB2NlQD4uGM=; b=AVuJ1//usJNhW16s2Lr5Aq7x7O
 teqdGKl1LiF6dURStGB5IYPgnyX7jhBGXMer2c7ZoG5/W/Y3/eBousz9H5/k2DlvxHYal0UCGfNOt
 wF4aK1Muqhy5LtVwGmjGO58bo0b6CbTKZEzpS5/xYhfVywkQ8bQAVWcNdd6B9SS7Dcsc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=c+Uy5qXMqh4Cl83VXnqilNdRfp2VcUq7mB2NlQD4uGM=; b=FBlHGvG9+2Myc3yuH+MYoetKlw
 lUwLE9sXieJc2tueupQiGqluT95s+Cu826MtLv+RuIN5J063vxVYBUheEkDzu4hoRd2kliV4jTjWH
 cjJ0A8dXhNwJoK0ITGu2L+PTodvgP/jErWVZDB1Mlfn1kJQJDOpcbB7ouo1m857Lcrsk=;
Received: from mail-wm1-f42.google.com ([209.85.128.42])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xflGV-000000007bn-4172 for openvpn-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 21:49:57 +0000
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so1706035e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 13:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797889789; x=1798494589; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=c+Uy5qXMqh4Cl83VXnqilNdRfp2VcUq7mB2NlQD4uGM=;
 b=AvVoz9HJvtv8yc5Mt22lwYZs6wR5CYSGmFOqaCqJMBZYfV0HDlSeGfI1yosI59QQY4
 ZZsyeixnyzn4OT36g3u9ycG7I4ZAdKpIKYS0G8GF7JfNcxyzgAWZC5jDaJ87eq6weUsO
 ttcaAWyNwEbMOyhLz0sMazym3nlu6L492iaBrauZ4tLwNT4NR9MumxgwPIVpg85A+/rZ
 gzJBi0/tuDurpYkEp8jwffZ+Dh5lUBOvcomr34ri6MzjEA5aGyCFuKH9N7al0gIewHRm
 TeUA1L9J1p/qdDeTNdVmZs0QJ0r9gu8AaucP2bg7kkFBGh5vMwqjvF0AQdJ90io28bU/
 LZLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797889789; x=1798494589;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=c+Uy5qXMqh4Cl83VXnqilNdRfp2VcUq7mB2NlQD4uGM=;
 b=Hqdb6Itr4v1ne5SGmWhJKbcap3SkNW1n/zaVobkhLKac2LpiTM39FdJcW5+ZvGE9rN
 FyR3b7xxwcJTUX/hLG9i7M9S7U3Nq0sJvA/Tf0E2gZkXo76A3B+LUbqLlddUR/jBNWz+
 vdhVj+kFkuqPd8slr99h6TiY+4+WI1qYCXLc7FqTtVPYE5DWCci5btl+ZkGK9933D7FD
 /5qZ6htRcFbJQxx4O0U+t2CeOT94AUshg6o8TIrtQ8EVqAKdg5umd3O8NQn9ZpGRw2k2
 rkFZIZF5bxKtvFEGvdIsd1p4GMqfVdCHjzA7Vspy4mJaDsT9IZXyjXIInsmG6xnPVX3r
 +pzQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF+hs04P97aKrdwK2sj2YWC3wLOBD1C1WKr+FoSpBy/qsYOgnFQSpfnxvzUXDwK9vv5PoJaTAsaaU3Icyg1@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE7nxVLzbAv9Dxsh1w3R86tM/vI26FUuKUBx4gfsdXZy/lCendq
 YSIAs1SPLPSm+CbBw+o/GuQH0R+Nf96IRFRkzS1I9gibYNtQcsXPpqTuqBlxZJDTs6M28cNVJG3
 d9stSgUcNsP+GWkFOdiFj4+grfWwFjar4SXkcxb5H49BY0SYZgv4rN+AIqIB8GfnFkTSd
X-Gm-Gg: AZFdTZe4mW1tdZbBpQ8ZPdzdzkGdwIl+3zsVRTXsFlI6nSoYzeCcT8ZkuJnSlKy9g3Q
 Ws0CYG40Wpn6jD3GJdeDWnxWm3CSgEjroZqrcG+9V9s75ca9x6454aBY1Kp0rifUNIIty+U2T/V
 DMoLUzQj3zhD1AT+jzlgGCxdLMIUiS6bFhwitGX14mWxEr3zIc3+sFy+jJEW8vQgNjv/6rCOiKc
 ANd/3BNXPxy3HPJPAPtAQEaZZ0tgIeRPFW3xLEPLv44cUaTwx7NSkBGR0VBdnzPGpSAaCgxCiM6
 4aE57DsSYUO6hgK9KbW6nDWwYBCcMkAq3iELUa4KrtGRcpnCuEP0bqu6APJ5pKLWAOStcCcQABs
 L6PLuSwJ6Z+WQm4K2fbAL8WvThKdbbJH3yZyXp7ls8K886aKI5StgZAyZ+y10Dui6CuNHqG95kc
 ABwlb8uPKHwHW+KgVL8RX80gy92G697MLjX6+f5bF+Bm9XEzz7S3ReG4/4blAKA1ijmqgByjZEq
 9lET2EY3W9bXZPRWtZcO5bDmymYX9IdbHXDxnRzxPSNlZtCQutBIga9aW1KY1FWSYb5nS3MyjD5
 At6HmLzufQHoRSeysmzQ+VoEMtDLtEMfbOTlQNNqaXEQntMR6OHQkDpX+Jsogip53I2phthOVhk
 1s0c+toEXpk9YvMLbkHSmLMhqBZPUKeYxOxlWY4Pe+jSNhoA/jYevKW5cPfyt7HJ4PpiaJAgrfo
 /owRGMGmoYZPBXaH+sJNd/elAfWsU5OV6ROMmL/g==
X-Received: by 2002:a05:600c:8597:b0:4bd:c852:6e4f with SMTP id
 5b1f17b1804b1-4bdcf8b0c23mr1440865e9.21.1797889789163; 
 Mon, 21 Dec 2026 13:49:49 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb1056a43sm219203125e9.14.2026.12.21.13.49.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 13:49:48 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 21 Dec 2026 21:49:47 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba267e3
X-Gerrit-Change-Number: 2449
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2449?usp=email>
X-Gerrit-Commit: 31bfac9948e62df7a841867ac114d54e66fc6d82
X-Gerrit-Comment-Date: Mon, 21 Dec 2026 21:49:47 +0000
In-Reply-To: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
References: <gerrit.1797643613000.Ief6cb27f745adf127847bc1966732b702ba267e3@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjEzMDAwLkllZjZjYjI3Zjc0NWFkZjEyNzg0N2JjMTk2NjczMmI3MDJiYTI2N2UzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <4702dd34afc2fa1e2fe646b75b6770f3f56d73ed-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xflGV-000000007bn-4172
Subject: [Openvpn-devel] [S] Change in openvpn[master]: env_set: Clear the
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
Content-Type: multipart/mixed; boundary="===============2416807849309175246=="
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2416807849309175246==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qKJKMJs+XQg="; charset=UTF-8

--qKJKMJs+XQg=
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


Patch Set 2:

(1 comment=
)

File src/openvpn/env_set=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2449/comment/58e8aa0a_bab3841b?usp=3Demail :
PS1, Line 382:         secur=
e_memzero((char *)val_tmp, strlen(val_tmp));
> Done in PS2=2E
Thanks for th=
at=2E  I do not like the resulting code duplication, and have submitted a p=
atch to get rid of the `cost` in `string_mod_const()` so we can keep that c=
ode as it is=2E  It's in gerrit 2461, let's see what folks have to say abou=
t it=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/24=
49?usp=3Demail
To unsubscribe, or for help writing mail filters, visit http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: commen=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ief6cb27f=
745adf127847bc1966732b702ba267e3
Gerrit-Change-Number: 2449
Gerrit-PatchSet=
: 2
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@gre=
enie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eo=
rg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerr=
it-Attention: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: R=C4=83zv=
an Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Mon, 21 Dec 2026 21:49:47 +0000
G=
errit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-To: Hansaem W=
i <hansaemw@gmail=2Ecom>
Comment-In-Reply-To: Gert Doering <gert@greenie=2E=
muc=2Ede>

--qKJKMJs+XQg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi, R=C4=83zvan Cojocaru=2E </p=
>
<p>Gert Doering has posted comments on this change by Hansaem Wi=2E</p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2449?usp=3Demail">Vi=
ew Change</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0=
;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/env_set=2Ec:</p=
><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; paddin=
g: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2449/comment/58e8aa0a_bab3841b?usp=3Demail">Pa=
tch Set #1, Line 382:</a> <code style=3D"font-family:monospace,monospace"> =
       secure_memzero((char *)val_tmp, strlen(val_tmp));</code></p><p><bloc=
kquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10p=
x;">Done in PS2=2E</blockquote></p><p class=3D"blocks" style=3D"white-space=
: pre-wrap; word-wrap: break-word;">Thanks for that=2E  I do not like the r=
esulting code duplication, and have submitted a patch to get rid of the `co=
st` in `string_mod_const()` so we can keep that code as it is=2E  It&#39;s =
in gerrit 2461, let&#39;s see what folks have to say about it=2E</p></li></=
ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2449?usp=3Demail">change 2449</a>=2E To unsubscribe, or for help =
writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/setti=
ngs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schem=
a=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http:/=
/schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eo=
penvpn=2Enet/c/openvpn/+/2449?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Ief6cb27f745adf127847bc1966732b702ba26=
7e3 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2449 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc25=
49=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doer=
ing &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Ger=
rit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<di=
v style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-=
openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Commen=
t-Date: Mon, 21 Dec 2026 21:49:47 +0000 </div>
<div style=3D"display:none">=
 Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Lab=
els: No </div>
<div style=3D"display:none"> Comment-In-Reply-To: Hansaem Wi=
 &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Comment-I=
n-Reply-To: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>

</body></h=
tml>
--qKJKMJs+XQg=--


--===============2416807849309175246==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2416807849309175246==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2416807849309175246==--

