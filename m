Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F8C4606A32C
	for <openvpn-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cfLRrOl9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=kcGHseC9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=OSuptot4;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=QBYjJdXk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/7YPYZ+VnpRwpiDWpdkQ929vx+jWYo8UZQdjfpUBbzg=; b=cfLRrOl9p6JiSmu9P8zp8zfW3X
	9ngJjQXkd7aZzLsRqIq/IuEoVY+CgrCeKD+uCs6DgSSi0YIl+DsKxFg1l6RMawnWx/8MnMhpsjRS8
	g3jqkKQcmRyEuX5cAYL3J+oQBwXxtMJvtvVrtdR8/v3m0oazjQ5dQ5pN5i/Sij93Sfwc=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xd95z-000000007xc-1n4O;
	Mon, 14 Dec 2026 16:40:15 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xd95i-000000007wS-3NrJ
 for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:39:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pFSvDArcFMShxrWg5rJoWxNscOzZ34zF6rWkmxhtReY=; b=kcGHseC9GM1O6gQuA0CPv7A90q
 Wmt61F6DWG7c8gvQU8hp834octATJT9gDes9iKe2quOK4h23xBSZ1KvC4IuUue1KShDdxMDGRA0pW
 mwtMRVTDGV1JsuCaYKsReYpgtM70jZN6ZWd1nd5Mz+Gs1N+1+fTKAW8g+Insi5ZmGecQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=pFSvDArcFMShxrWg5rJoWxNscOzZ34zF6rWkmxhtReY=; b=OSuptot4eaWn02AOf52EMq+7rG
 Fs+c7ifwgCfTTEVeR0XSduj9AgXM9eUhUucm3aofwev9TetIR90yDTVtZeSVk5YLNSUgVnl8nFbcP
 msas7goBOJyINtc1VSffJmLRvxIwvmHb1zIGWOlBDjqF9C/WjVKsT5jOMBjPOmi7bS8A=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xd95c-000000002NC-3OBq for openvpn-devel@lists.sourceforge.net;
 Mon, 14 Dec 2026 16:39:54 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso2061837f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 14 Dec 2026 08:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797266386; x=1797871186; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pFSvDArcFMShxrWg5rJoWxNscOzZ34zF6rWkmxhtReY=;
 b=QBYjJdXkSQy+WMT7IGyQiO99ucFp/7K49J/VuIs1rLttY8OZCDDYbaOOLAp1RIcjr9
 Ng1lJQMPKkFFdfiJcZirUtOf8bdKYPHGHzY874bQbAY5LawnVPHssohmR628Gxiz6lnD
 Jb2AaQMT+eWI7bjLp+j3GJH/5boQKyGxrN1Qt9WBBGz/y4gT/fKQYAXvF5GZNK/h/yhu
 J8B+sZs+wnZwK3jWd6+UrNTaMEunAFOmYGLRsane/kAoH0NSPhRrz/XAooQ6K6i2+U6f
 3BwNur1KyU83ceRuGstu95LMNSLqg1BMfJTACSjByUCaZwxa6OIZUTql+I/L2Eo3NNYm
 fCKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797266386; x=1797871186;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=pFSvDArcFMShxrWg5rJoWxNscOzZ34zF6rWkmxhtReY=;
 b=QOdYV60TPrrPdpqj2ggMxFUxdYaK3Dovq/GhONa4QItSddmAikQYEu9RhKcpPPFzKA
 E14ewdukiMyJiyt7vyML4Bd+ceyUrIlnkq+WGMUtjpzTEoVvgGtr+OKjDoENB6WnMPyd
 oTNCsywlG6q9w4lcM6/iS5KmG/Qu3gQroxzdKSeISnOrcL4IGMNdSgDwt8g1t0gUwXHn
 qbk+G+yTFCpSYy03ddxaXfQZ0/5dW3hLB2eHoaC8eo8eGTXZhGl7SfQYlbLzM4jlmHk6
 g3F/nXZg9I690Ja+Z7/wss0hUuBPGdnHfKqWq54qrce0Dgfz1mU/HukptfwYQHJeo5Ka
 tNCA==
X-Forwarded-Encrypted: i=1;
 AL+hErFO2mTYM6dNJmDXKRBpxm3V/BdJnOJaWxbMmKtjwJZhaI8Rz+CnvUOpt01vxug/FgElrcX0Xw5NljEdvM5y@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGQXjAzI413Ae+42r957/c16NKqscg8cUko9LqCk68rrUB6Cmmf
 9/siR+UuuR1Du6l09ftK0NIGDxCY9jbivGEv9xrYIAQRmLdLBeL6NJIs7l2WsPJQL66c1MRTkM/
 iGqdkRKLPydTX5jwUB/MDfrSgrKQsGyCzQyLqTIjJLeOxhTltiRTo2upaifxHh1EgSAtcD2Pp08
 xgp1Qtrw==
X-Gm-Gg: AZFdTZcXr+pYoLGZhxzJjobZtXQXAJ/FWlYwPna779+/OYqF0brjOh4WDQZe2pi2PKh
 LXsLfZbYweqk4sOPRdk7V4DzVfvhdlEwyaq/5+JmOTcayvDy18jc11fTABoJ75+3RdnJzb2hoyO
 be9xjeXydohtgo0RDWUfJGS2PhchfZGWxk6e8QHsNT/CeDiuhT2HyXQu9IhpuY4a1vqq3Nrut5H
 osrysQPr/fQoXyDkcsR9Vf3ttWeebpRxD9O337hS5TFHzjurTO5yTY2++eqabKigtdU99Ivh1nG
 eYK6b6IuFoFxn0P0/JK33si9VqmOTVJQnKW9Y1rcmlk3Mn1BDAXskQkdw4GydF6FZEu2f9aA3vl
 U7JNZBxKSUL9gqWbeVexdHUCHFFMl7LN3+1MjHkUKQIupqk0jqZKZ9Wo3ujOxAC8DVJ0bpWXPz2
 WUy4gsT4SxRXTDDGjbfiL/PQ9y6OGzY5isVILQdGn5k3GrIsKU6MPRdUR06FsHxhJ9Kq5hbRKzU
 5fweOLv8d16POzUJFBm45qmBxtfHTogeC/4VRO+3e999R27BtpEXbedGU8VF1FQEFDpsS/RYEo3
 3hEUmuarW9NFaLRB+QotUNUruuIkNZVK3ROY2XJQ78oBfNlPAM8dAXMHMHml3NHaTOlNOa30ngJ
 V8q8jhimn2FE57YqSO3sNOvCSumH+FKg4s+QTrr3yQmEHuLHcK26gs8o05SdI3ubmAuHps/b1Z+
 UQyD9HxW1YE4rq5oN00eve1/UF1owlCpBG9Mzfcdd2BnUKVlLjnRzrlorqV94=
X-Received: by 2002:a5d:5d04:0:b0:4ae:c8ff:2302 with SMTP id
 ffacd0b85a97d-4e4e62ee3d3mr13082167f8f.49.1797266386083; 
 Mon, 14 Dec 2026 08:39:46 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c2fdf75sm11764505f8f.15.2026.12.14.08.39.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:39:45 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 14 Dec 2026 16:39:45 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f
X-Gerrit-Change-Number: 2145
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2145?usp=email>
X-Gerrit-Commit: bb5d14ba03985edb104470c9df51ecdebd583d1f
X-Gerrit-Comment-Date: Mon, 14 Dec 2026 16:39:45 +0000
In-Reply-To: <gerrit.1793957909000.I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f@gerrit.openvpn.net>
References: <gerrit.1793957909000.I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzOTU3OTA5MDAwLkk3NmNkNDI0YjM0ZTkxZjA3YTZkMTg3YjIzYTI1OGQ5ZGNiZjdlZDBmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <23b56f5145eeb14168099217e6d010bdf859d3cd-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xd95c-000000002NC-3OBq
Subject: [Openvpn-devel] [M] Change in openvpn[master]: ssl_verify: share
 fingerprint and x509 env helpers between backends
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
Content-Type: multipart/mixed; boundary="===============8482127750263353776=="
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8482127750263353776==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="w9ypSs6XVoQ="; charset=UTF-8

--w9ypSs6XVoQ=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E=


Frank Lichtenheld has posted comments on this change by R=C4=83zvan Cojoc=
aru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145?usp=3Demail )

Cha=
nge subject: ssl_verify: share fingerprint and x509 env helpers between bac=
kends
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch =
Set 6: Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2145?usp=3Demail
To unsubscribe, or for help writing mail filters=
, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Message=
Type: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-I=
d: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f
Gerrit-Change-Number: 2145
Ger=
rit-PatchSet: 6
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer:=
 Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <open=
vpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: R=C4=83zvan Cojocaru=
 <razvanc@mailbox=2Eorg>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc25=
49=2Eorg>
Gerrit-Comment-Date: Mon, 14 Dec 2026 16:39:45 +0000
Gerrit-HasCo=
mments: No
Gerrit-Has-Labels: Yes

--w9ypSs6XVoQ=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, R=C4=83zvan Cojocaru=2E </p>
<p>Frank L=
ichtenheld has posted comments on this change by R=C4=83zvan Cojocaru=2E</p=
><p>Patch set 6:<span style=3D"border-radius: 3px; display: inline-block; m=
argin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span=
></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145?usp=3Dem=
ail">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p=
>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2145?=
usp=3Demail">change 2145</a>=2E To unsubscribe, or for help writing mail fi=
lters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail=
">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMe=
ssage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/V=
iewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2145?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change=
"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I76cd424b34e91f07a6d187b23a258d9dcbf7ed0f </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2145 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 6 </div>
<div style=3D"display:none"> Gerrit-O=
wner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=
=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Licht=
enheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> =
Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </=
div>
<div style=3D"display:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &l=
t;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D=
"display:none"> Gerrit-Comment-Date: Mon, 14 Dec 2026 16:39:45 +0000 </div>=

<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"d=
isplay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--w9ypSs6XVoQ=--


--===============8482127750263353776==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8482127750263353776==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8482127750263353776==--

