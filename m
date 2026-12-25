Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9A7606A31A
	for <openvpn-devel@archiver.kernel.org>; Fri, 25 Dec 2026 17:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gD3JlEMq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=O0CLQOVN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bIH9VR59;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=afceM/oV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k8G4QIiVUVQ5o54fKrDesNdanjWHaXSdF79+ZqQ3O34=; b=gD3JlEMqDNSxcide587ncXEESY
	kw2qCFji5slkRu8NWZuRsV0NcjBFPDSrMwKherCO5HT3WJYUT5c8q9rA5yAoIwuaWSyXn31vH44sA
	PNegfGr7tZrUz4H3jKPXXxvZ20HGUsW3cfWs8o5ds4WzfmicfN9zdc+ea0tBW/4IQlqs=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xh9Za-000000000U0-29kI;
	Fri, 25 Dec 2026 17:59:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xh9ZZ-000000000Tu-3LgB
 for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 17:59:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dXusmhKHEHn6tMNrqAfQxV/RgXdJDNUpsuYrBMrluKs=; b=O0CLQOVNP337HLM94GqIyi1gOM
 4PJ1LMf95AgR+rjJXuphScZYhbz+Hb1o6IWiTwboa8OM3KfEEYDO8LP4hkI8UTjjZRiLNjtYBSF7e
 593qkdHqsfc9Avip5g8/0QRqyfsMJTAyFlQmlxYvTOmMXnJYnHIjPogEyRP1vqMU5kS0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dXusmhKHEHn6tMNrqAfQxV/RgXdJDNUpsuYrBMrluKs=; b=bIH9VR59wuH7/WBynkBib8dCM/
 wXUW1bJrzDE4P9ZsDd7NF5wFiFwyV0DWUXnWV3UI0i5cMeT4sdDh9XBwH4o9JHOi0e7zejxQLj5pn
 fUDHCjW/kKscRinYlcovCOR1X0tXuZ/c4KiDDdCCIwwWm4mxf/CVETqeNzJLpZuInRVQ=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh9ZY-000000006eZ-3MxE for openvpn-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 17:59:21 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so26694815e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 09:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798221554; x=1798826354; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=dXusmhKHEHn6tMNrqAfQxV/RgXdJDNUpsuYrBMrluKs=;
 b=afceM/oVB59xwDjFG3iU6T/IbHXSramLbB/rpj/NdSJyvi8khEync6C/TDtUb0dPV9
 PzlYOfOj1ClDzG62YdsoYll0s3UipMSdHJJY2QX8jtS+f+4Z1bLKI6vZ/ytiTJVjkJ/A
 8JZ8CtO/0gS0/WnflFYBaXNIyakq52hmFQobOhOjCgX2NkzzBL6EwgvWyzScdaULMjfQ
 VRE0pov0U2p062j8y4FQvvr7Rv+0hS3qMszbeuthuCFNfnW9KvipwyxO0/W70Yt5o9Ax
 PRzf8tKVn/VmstAu0mIGnDZZ2q545vnjIlmWge/Is1vo180HNo50zdrxaGlBMHRbFJZK
 Gk5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798221554; x=1798826354;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=dXusmhKHEHn6tMNrqAfQxV/RgXdJDNUpsuYrBMrluKs=;
 b=SqeJFRZEEqYrRMUTiwBYHm041HBPIcNkYQVdMcrJAzpMNZrd4EuKcjQOuBuYJOSYcO
 ZlyXeBAT0qOD08nlgZ1b5YoWSTo9ICtgVOKRc1CBuLa6ZwbFmCVAkzBL8T6pIGUD7ght
 cEM9wUySzvBrvBDPP+wR5v7bSyw4ncL8uBvmLmS8zRo8/N0sFe+uQc7Rm/xYwNeuHgIY
 +C/nb8wgdxaaHmwDXGtIPs9RFL6XqInBwWAGJw/VQcj2F9zJjbAxPaqcSu9O29GhYTN1
 MfRpKWHsvkZQrwvPxie1oo063LggiJfw2c61qYcGAvnkfcrDd343urUDlQJuhTRkuw7C
 mHxg==
X-Forwarded-Encrypted: i=1;
 AL+hErHtsJlUErcFZaAUr1LssEan3CeqsKCQZSGTWRKRVwzbi4sTGWcVAibsUySofIJ4ySQ2sa+pfynfN8FXmbrq@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGZ62FqiXmyLMomtPhHxSNo+yw0qm0KoCVoL+VutyDJzcnJ/P+P
 54EpjChiELGqvkH6qwrvzltEvY2OiRpiQA0McvMSjrc2CsqaOStNt4hLrEn6UpKYUbiYHkQWbnv
 xowNtLPVGnZ6K46YkOwOl2m/22Cf/zp1L8FPJ3b2vy2LJ9gpXMS2SN6WTV/qrDQdjqIP5
X-Gm-Gg: AZFdTZfMA+nIPewgz6ecSTvE/+yEq1hu0WyKLrB+p6pHM6UMldfwnVuY92K+tUsNTGh
 61ChdQNikQ1j126QRLWL9HYBSDntC/MbvZhELUbynm2v1cwwo5WlYblWYe4v5em5b0VA69iv2+W
 TLjpUc/eeiHjwYkdmNZ334+BMK2IbIF3mTZoQQos9JniXhsWbCe9qsyPKeK3IPgrRxf2ZUPZOo8
 ZpZRaaQaQc/B2KX8JBHLfdCdRJqsRRKwa8tVuyx4rPSHaxJsSvRjUurKjN0P8lHLVLsT9tPoqv2
 j0QStM3wDCMUmLJSW5mb9RjMt5IYoIIDCWKq6/0EM5FiPta4/sID/rtRbeZyo7lkCa2rYaJFxt8
 YOfPqArYbV17fpT9QvI5aIsesJI5ltIXTvaXTSiNg70xRuyn98wILZevlYSMrvXnreMfMcfDDyx
 L46WwNKIDcdIFM4c8JK5G57NBcb8QH9hjcXcrJNCt2JY+osqTkrRu7crLa1vaHSdlCSdote7H7j
 Ix1lcyXAXIdWbrg7L/hYM0fFmeTxyzZ79FjXEv09pVd372B6tEAJrKAvyxtpG9nDAVWYLHJ1zwv
 0TxoRyCPO/J7inaVYsRXfVHgxuY7Wt7uBmxr5V+71xzC/W/SxprJGPX+/dYGKNA7TqTmCzNCPkf
 2G97nXv0f40fifXn9Z48eQCQQo3rg+Pk2VjG+BTBsYsnFs6CpGtrHuD3x30V4X0PUw6pbOyYlvu
 g866IJq7K/l9vzJJF8wqR6PkinkhW9dYt7xeG+DQ==
X-Received: by 2002:a05:600c:a0a:b0:4bd:a2c5:1baa with SMTP id
 5b1f17b1804b1-4bdcf8abc58mr211589495e9.14.1798221554144; 
 Fri, 25 Dec 2026 09:59:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f74adsm502768775e9.14.2026.12.25.09.59.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:59:13 -0800 (PST)
X-Google-Original-From: "Nexory (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 25 Dec 2026 17:59:13 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527
X-Gerrit-Change-Number: 2477
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2477?usp=email>
X-Gerrit-Commit: 3dbce28a5296eb2411c2e7870c11146e956673c0
X-Gerrit-Comment-Date: Fri, 25 Dec 2026 17:59:13 +0000
In-Reply-To: <gerrit.1798191887000.I738088e6f36e8d0aa455a10f44e9957b1cbee527@gerrit.openvpn.net>
References: <gerrit.1798191887000.I738088e6f36e8d0aa455a10f44e9957b1cbee527@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4MTkxODg3MDAwLkk3MzgwODhlNmYzNmU4ZDBhYTQ1NWExMGY0NGU5OTU3YjFjYmVlNTI3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <2cc61472849b2e0759589fa8f78a956622f8c632-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xh9ZY-000000006eZ-3MxE
Subject: [Openvpn-devel] [L] Change in openvpn[master]: ssl_mbedtls: support
 --tls-ciphersuites
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Nexory \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: NexoryOSS@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: "Nexory \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5821922813738315600=="
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5821922813738315600==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="2ifL5ruAFu0="; charset=UTF-8

--2ifL5ruAFu0=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Nexory has posted co=
mments on this change by Nexory=2E ( https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2477?usp=3Demail )

Change subject: ssl_mbedtls: support --tls-ciphers=
uites
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 1:

(1 comment)

File tests/unit_tests/openvpn/test_ssl=2Ec:

https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2477/comment/a2ba48bc_55a3fe3f?usp=3Demai=
l :
PS1, Line 351:     if (has_tls13)
> I don't think this is the best beha=
viour and is also a bit suprising that this happens=2E
Agreed, `--tls-ciphe=
r` is now only for TLS 1=2E2 and older, as with OpenSSL=2E A `TLS1-3-=2E=2E=
=2E` name in it is an error that points to `--tls-ciphersuites`, but I can =
turn that into a warning if you prefer=2E



-- 
To view, visit https://ger=
rit=2Eopenvpn=2Enet/c/openvpn/+/2477?usp=3Demail
To unsubscribe, or for hel=
p writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527
Gerrit=
-Change-Number: 2477
Gerrit-PatchSet: 1
Gerrit-Owner: Nexory <NexoryOSS@gma=
il=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attenti=
on: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Fri, 25 =
Dec 2026 17:59:13 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comme=
nt-In-Reply-To: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--2ifL5ruAFu0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Nexory has posted comments on=
 this change by Nexory=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2477?usp=3Demail">View Change</a></p><p>1 comment:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>=
File tests/unit_tests/openvpn/test_ssl=2Ec:</p><ul style=3D"list-style: non=
e; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"m=
argin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
477/comment/a2ba48bc_55a3fe3f?usp=3Demail">Patch Set #1, Line 351:</a> <cod=
e style=3D"font-family:monospace,monospace">    if (has_tls13)</code></p><p=
><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding:=
 0 10px;">I don&#39;t think this is the best behaviour and is also a bit su=
prising that this happens=2E</blockquote></p><p class=3D"blocks" style=3D"w=
hite-space: pre-wrap; word-wrap: break-word;">Agreed, `--tls-cipher` is now=
 only for TLS 1=2E2 and older, as with OpenSSL=2E A `TLS1-3-=2E=2E=2E` name=
 in it is an error that points to `--tls-ciphersuites`, but I can turn that=
 into a warning if you prefer=2E<br></p></li></ul></li></ul><p>To view, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2477?usp=3Demail">=
change 2477</a>=2E To unsubscribe, or for help writing mail filters, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a=
>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div i=
temscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><l=
ink itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/247=
7?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></di=
v>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div st=
yle=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:=
none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Id: I738088e6f36e8d0aa455a10f44e9957b1cbee527 </div>
<div style=3D"disp=
lay:none"> Gerrit-Change-Number: 2477 </div>
<div style=3D"display:none"> G=
errit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Nexory =
&lt;NexoryOSS@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Re=
viewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Comment-Date: Fri, 25 Dec 2026 17:59:13 +0000 </div>
<div style=
=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:non=
e"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Comment-In-Re=
ply-To: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></ht=
ml>
--2ifL5ruAFu0=--


--===============5821922813738315600==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5821922813738315600==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5821922813738315600==--

