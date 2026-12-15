Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D926D606A31D
	for <openvpn-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kmGWOjk5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Z/A7tLml;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bYvyPpwM;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JZ+p5/ke
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A2Q1RnF2jao7K9vXHnsPJnsthbk3V3BMS/zhpgMkBnE=; b=kmGWOjk5nmdDKtIX4serUBny5z
	VpYlAg9/06kzW3eisIgdOjA53M7L/vYRLUuNfH0BvYFjKJcruOxiF0CyqcHxelEg8QTn5bU3Athrp
	J2GwsGMZdtzzebD+V+MQTtc6D1xIDmBIkiCzpOBzzjvTAWkEVz55KtPjOHvz4BiIF3EQ=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdakr-000000007na-49eb;
	Tue, 15 Dec 2026 22:12:17 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdakq-000000007nO-2JyV
 for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 22:12:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9HCXJmZ+qNly6wcX8zNNPSGf7DQOhfE2nC7OTfRrLC8=; b=Z/A7tLmlsyapDLRktYfyWoQOmo
 I/GJ+JvAUUhyaaj5ajcdcBcjmjJK7fja+ifikU8Cs7qeRr5Cr+K87bYfMGcuvbocnBrJ0OpNFf09l
 Xg6Xij1/bsoa6yguuh2NtXTR3qgRKrO4BNzj8tpEt4BMk/0YgGcAl2x6czNFSpfPDfvg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=9HCXJmZ+qNly6wcX8zNNPSGf7DQOhfE2nC7OTfRrLC8=; b=bYvyPpwM+p2g1Ry8RJT7k47jNL
 Ltn3px0oN61ytDWA+ELH9/tuz0KY5K86JZ/bmB/PoEonhHFdKkbHar7+6sTGiqurU4s60sd7jonLO
 w53d+M/58ZnTLYfEFM1NamFS9uAYIqUpip3r9WN+DfACp4quoMgcPJpX8b4SY7+zIwW0=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdakp-000000001BI-0Veb for openvpn-devel@lists.sourceforge.net;
 Tue, 15 Dec 2026 22:12:16 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so824257f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 15 Dec 2026 14:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797372728; x=1797977528; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9HCXJmZ+qNly6wcX8zNNPSGf7DQOhfE2nC7OTfRrLC8=;
 b=JZ+p5/keUuNrRrnFEzHS7+Gq6rewZsbBVKSGUImInk4sjmvgIR/50L27pa5yw6MehQ
 jYHQ2zJRB6SqpQJPePRSapjETFuM30C76oSg7bY9+rhbihUmUq5PM0SXw717TVUiDQ08
 p11ZAdZGTyOAR4Hn0yptTYjgnfiBWX5g4VRSmx0rs2bTIlkhn9TMRtJaQF0l0eyDJ3dK
 UTwpCTDkhDbCHnGIteZpEfLjrCyzUIuQ94sP+lZpqjQz6+FIc4OKIkPRJ83y0ejRuMHI
 Un4v9QpseFBIUXvwA3AtTMQj7Mpmvi46uXqT35YD8ifgqg4KcobJwssiyCnhQKawxAwa
 /xeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797372728; x=1797977528;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=9HCXJmZ+qNly6wcX8zNNPSGf7DQOhfE2nC7OTfRrLC8=;
 b=dDV0LaSxS/g/7gPeD41I7usjVbJl71gum7OoHa4u22zupqDwVRe7KZ8aaEAXAubf2Q
 GRTVaCDl0ZY7qVgFi4Be34Hujg2n6QzVAf7WorkkPkxjHKMrJNulKA+m0IQi4PFe1EY+
 MmQru+RDND7RQ/DogbnO9GcdXye17PNXaOroAwCcmHrxmQ9OzBIKtD2OkPRecaC7KePk
 YhXGlWp8PvvEqnE2qbeK7VZDhWySw4vkYzCfUaPw2BzFZSBjBvq12QEUNrnqC6EmxIJ+
 BwvZNesekC40nZaoys94jZQV2EkK4QWKyAG0t25G1eBu5rstwz9yONAaV7CSmLihpZKH
 iXFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEyv41YIWu72Vt13iRd8xgrPRLDttppANY85I2yONfeS2NUhDEdCOoLk2nUZKWn/IafHTFd6oqPKEk9iMxw@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE4uN7u2iwRHRPt1K3HT7Alvc6h5Qf7OPrKRiS3L13UVUp2nL1h
 G0bmKwv8oVirddXoa+0ZPkyJOEiaw/s5c+qRIZgWQVeA3DMk9wo1DnSJYUskOhP44zAx8N+WEKc
 K99eQWZmViVbMdDIybJ1YwWta1fKhgioxLgTLNdBGJ7Zvmq3JBT+rT6SPit88xOyywIPb
X-Gm-Gg: AZFdTZe6DvbmddAe7h5bzrGtJDLMfhTZJpNO5QKOpV74XdqoLgvjFq0Q1TyIbo7YoRs
 h4DUhjV/qdx8nndlMy8ZnorhtViMa0ppp8PlUWLZh9jWDqa3/J5eGB7L7wpUKqP45QQnG/xlbf+
 vameuhMq9p05901q8XcRMuia41dKsLaNs1/zV3Frb8fdttC3mxRtowSI04+C5NKRQ9C619CZrYm
 9ndQXZ3vt09nQqGRr0w+NZ7aYRoS1xlNYpPp3wUqEAk9DqRM5GIP2Q1+3WibRQim3uD7i20cC0e
 6Ezn3RBAj3EDNPH1jNCq8rxTaQ8qZeXr7AJyArafJLZYXXnrOjCDLk0yWLmi7uoZE2It2oXY6OA
 Hyc94H1lz9T3CeEGL2RSX+XKyOK0LyXeB/wOih3TxRCe7GN34Uwu7eu41S7s9mCFEXl3KXpp7Mu
 N4mMwHVuyXOADwy4+b1GlkMBtH8nBqrFqRPd8DOi1LZkThoBC5ZkWk/GWtcjIgATfK2Zx9iyka9
 gLi1RuK1y7nkiBivNjv2oxAxaTPI783W+jOoeEZ4upVT3BH0A2QxAI53Bf1pNhtMbse2W8KRVcx
 fwhYMDU5c97YvZglpXE/t+I5WeU4QfMZrOZpu7EfjF5GZer9wmlS4dwmIkwFs3lRvLqX/8Q05eN
 tDLGWKv0T9UzC7pk4lZKCQJpHJthFjTFgTtLdXUhiIA4tqpm1yFN9Z/TW6ymg0wk3s2qdIXjgMI
 WB0gBXS8DZlwm1LtXR0gi0lEFtjaekmfazHkgmrkyrT6gKrd7kDAc9a5vGR08=
X-Received: by 2002:a05:600c:630a:b0:4bb:ac7a:23f7 with SMTP id
 5b1f17b1804b1-4bd936b9591mr6322325e9.26.1797372728417; 
 Tue, 15 Dec 2026 14:12:08 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9286ea0fsm7661005e9.1.2026.12.15.14.12.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 14:12:08 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 15 Dec 2026 22:12:07 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I33575c7918c07d717abc152b5b2bab583a31781a
X-Gerrit-Change-Number: 2440
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2440?usp=email>
X-Gerrit-Commit: 6a710539a8388f66e4c646b7f52b37c6ed652c7c
X-Gerrit-Comment-Date: Tue, 15 Dec 2026 22:12:07 +0000
In-Reply-To: <gerrit.1797372395000.I33575c7918c07d717abc152b5b2bab583a31781a@gerrit.openvpn.net>
References: <gerrit.1797372395000.I33575c7918c07d717abc152b5b2bab583a31781a@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MzcyMzk1MDAwLkkzMzU3NWM3OTE4YzA3ZDcxN2FiYzE1MmI1YjJiYWI1ODNhMzE3ODFhQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7c50d9975859f2c7b1bc97f36d9f65f041270e8b-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xdakp-000000001BI-0Veb
Subject: [Openvpn-devel] [S] Change in openvpn[master]: options_show: Fix a
 sign-conversion warning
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
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============3492959250718153432=="
X-Spam-Status: No, score=-4.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3492959250718153432==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="5niLax+tnxc="; charset=UTF-8

--5niLax+tnxc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2440?usp=3Demail )

Change=
 subject: options_show: Fix a sign-conversion warning
=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-- 
=
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2440?usp=3Demail
=
To unsubscribe, or for help writing mail filters, visit https://gerrit=2Eop=
envpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Projec=
t: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I33575c7918c07d717abc152=
b5b2bab583a31781a
Gerrit-Change-Number: 2440
Gerrit-PatchSet: 1
Gerrit-Owne=
r: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razva=
nc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourcefor=
ge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerri=
t-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Dat=
e: Tue, 15 Dec 2026 22:12:07 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels=
: Yes

--5niLax+tnxc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 1:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2440?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2440?usp=
=3Demail">change 2440</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2440?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I33575c7918c07d717abc152b5b2bab583a31781a </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2440 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Tue, 15 Dec 2026 22:12:07 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--5niLax+tnxc=--


--===============3492959250718153432==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3492959250718153432==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3492959250718153432==--

