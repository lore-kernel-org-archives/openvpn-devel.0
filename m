Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CA6606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 09:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=bpV8EhJf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mb+DdMik;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fvDI7PTF;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=BliV1zMY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NGag+hwn1veL2o1C+vR9I5CjhG5YJmm5CHRampRK1ac=; b=bpV8EhJf8GAuP+X4zlpSL3fodx
	3/hOH0yBNuYxLLqtN5RNX/3Y22Sq1bOP9RFoCpaNtvbLERlTqdbcZDjKPZd5wBraWAhZfuNjG3sty
	23QPu2NMJUudl6Y+tf9rGqbLZnrrfC3hFMYwUNtJMY6CsQuWA/Jpa9I3cBgQf1tS3Bzg=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xeqvK-000000003ty-0GY8;
	Sat, 19 Dec 2026 09:40:18 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xeqvJ-000000003tr-244M
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 09:40:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Hz9WbtYtiF7ZJG4VR3JOaHBgzO4vaR873MSo/WqO1oE=; b=mb+DdMikaizU526rLca4Mui658
 M+Qo4U2zfgs36Z6eFqJXLysi2w33GS4gIBpIxS2Ggz8xtPR1ANJTw4wjlekdyKC4Is6z1fPfu97Zj
 ZLTU3fgztDbF7x97JnYRGFZHpmYB0HJyDqDYVDpYZfPPopiKsVsmwwfT7/gEFwY5zlaI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Hz9WbtYtiF7ZJG4VR3JOaHBgzO4vaR873MSo/WqO1oE=; b=fvDI7PTFU/deBDqSxXVRJfWTMG
 ckSzmbAP6TEaTDe+2KhJDTEpHqYt6XWwKben9nU+/0lxmA+FcAFm6AtAIKSqrmKtWJo2J8fHUVU9L
 d3Q5uXehpOMc2o+9LodPYSQ8lGVHI4l/pz1V117c+eb1M546T6pDmNyYH1cfvOotKsg8=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xeqvI-000000007AW-0I0F for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 09:40:17 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4eeb3dfef6fso288014f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 01:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797673209; x=1798278009; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Hz9WbtYtiF7ZJG4VR3JOaHBgzO4vaR873MSo/WqO1oE=;
 b=BliV1zMYn8yqek9YGV3irPpNUxa5WKdk7RvWZ9dEmXd+EOna0XW7Z/ym4IWGVEh/7U
 +1T/KUHKpQnFkCSHVA9raS6mS3ss1NCWpCMs5uRDSBjwBI5sGYt+03kT44qBO1Io/rvZ
 FEb/xXybiL8D6NnIf6GZ46XsckXvQHakgEYCc0cgD0tc3YbSQzrVy+Ks83s1kdYPTTGW
 CuDud43MKqaWweg/yWLm3L82wn7Zs20sB6cDJgBiP3vEWGxhjTkHn9wvneTovUI0SFPk
 4VT+EnBhNEsbGd6F3s95+YwP6hCxNXbwfr83M3dp2F47csrfZmGRP3h+LS3sx6wFw9XB
 0Mng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673209; x=1798278009;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Hz9WbtYtiF7ZJG4VR3JOaHBgzO4vaR873MSo/WqO1oE=;
 b=WTYdTnHQVjVxrEW3mhB+YaEeS1kgS0Z7duifhMWbhgFmB0+WIpb6iU3ptCr4j+VAoG
 /Mj7l8RloKY/4BeCBGOe8C+sJwZZBL6hR++2a7UPu7Q0bX5/G47tBRMIj9h/zmWKw5Yu
 pgfCC005kUFcy3M3pDbZAeoqN36dGShF5WN6QiRv504KlQBS+uIw6TySlWg7+Ma/QsNB
 mhKrrSFyoAM6qjGDmufMjGVw+GhIzB/pCBMcObTxcEbdQWI1UyVJk4tc6c+Ed4ck0/0k
 n1XnhlKD1XlJH0jsiXwO5ADa3o4836rkmSLrRcHzy/W3RVf/x+bl1VZ3zcMi29VaNzA+
 JSeA==
X-Forwarded-Encrypted: i=1;
 AL+hErExNvxFFuoJqGO/f6KKdx9wzakxaV88f+VTzXhj5S21eetqPi+gBvh6V/GQamRIW5vF6BVHrWq7+9FEna6n@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHgYpXT92lP0RbhDeKm4uTj38urY9xUK9eoglpGOjthskNThF/B
 acHgNoOFBrPL6zcJ/vvwKxFPDHRmNB9OSJiHxjKKV9SeATY4O3kt4V9alH/YUJAamk1R1cwS28v
 q2Hy5ywsPYBwtlXlgOGMTHzOflR17XdwKUOXNV144FVR2fFQ9vS5Tf5LdW0MveoGjMEKF
X-Gm-Gg: AZFdTZfnW23LA/oM4Ju6qhbXa7JEHmbbAMZ/6oThJ8IC5SEWEeQlSErgALztrUSl07R
 7WHyeDZIJu4/yvXB8JWLrmuYjgk0p5pmXVPXLgDTcTgER2rLfnYcZXArk186sfAZRl1LK5vbSF3
 k9WnvZpMrRO4hNarGudt8T5HeX28VrYm5OQsUFFlZuqR59nJVMEEUwt+mUxZk5XW/3J7N448SyI
 bigf8RZr9oF/CBBOXeGCMYfgxFA8rJkPnrXV58/i++lK0aLKDPUpKuB+QJlSvd4OCrIfwqTelv+
 EqowZo+5OEeqDil3p+Tmp+0bskQs5q9iikAJKfMV5rQXaL9tjk7TJ7oB0xnGBWD7mmRlNiFflRd
 nyOCiaxPUEYtLsPIrBKqm9ly0tPDh8pm+Dtv3HTn8/4YraGiaMNpsNS2/cFfyr80pd2x609HY50
 fOF+rGe2SUVOFfZDZSXNtlANF1Pv5LBrZOZGMod0P+StjoX6D87TzXObwlQ8sl9IJZBVhhfxWgm
 62lrarKspxDozF9nDJsBMiRRKNetpy8ATd9Vfrfum3ATesuglqEAUbH+nWOc9aGZ4wc9Jvhdunt
 ozaSaH+In6fIxJk3Ws1nlqfOFdmtvJZ5ymFgTqsYnR2lRGSypUvL23tmkhdUPDb9PGD0Tq8Nk5m
 QRRyR69h+4nQZgiEShZmLtQg/BN8AqqEbu1NopS7/E1eNIWqlA1PvBsXR47ARtqvckaSptvkidP
 EMuyc8hz2UTNYuKFrllncNEI3rfbMM4tFn84zALQ==
X-Received: by 2002:a05:6000:2011:b0:487:27f9:844 with SMTP id
 ffacd0b85a97d-4eee4de0076mr1850920f8f.57.1797673209354; 
 Sat, 19 Dec 2026 01:40:09 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eedde09ecdsm2806477f8f.4.2026.12.19.01.40.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:40:09 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 09:40:08 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I9ba8d31172c51d34b16589619a6b91668fa2346c
X-Gerrit-Change-Number: 2447
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2447?usp=email>
X-Gerrit-Commit: 110852cbbcb327cd5a345b7150b165933d9a7417
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 09:40:08 +0000
In-Reply-To: <gerrit.1797643603000.I9ba8d31172c51d34b16589619a6b91668fa2346c@gerrit.openvpn.net>
References: <gerrit.1797643603000.I9ba8d31172c51d34b16589619a6b91668fa2346c@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjAzMDAwLkk5YmE4ZDMxMTcyYzUxZDM0YjE2NTg5NjE5YTZiOTE2NjhmYTIzNDZjQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6121c5bb4a12003e8fe57b277299525e7c9c6ce8-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xeqvI-000000007AW-0I0F
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: ssl_openssl: Have
 OpenSSL clear the received control channel plaintext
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
Content-Type: multipart/mixed; boundary="===============7598185740222206709=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7598185740222206709==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="jqPvdS92iHw="; charset=UTF-8

--jqPvdS92iHw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Hansaem Wi=2E

Gert Doe=
ring has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2447?usp=3Demail )

Change subject: ssl_openss=
l: Have OpenSSL clear the received control channel plaintext
=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Build-Reque=
st+1


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Ge=
rrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I9ba8d31172c5=
1d34b16589619a6b91668fa2346c
Gerrit-Change-Number: 2447
Gerrit-PatchSet: 1
=
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwa=
be <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-A=
ttention: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Sat, 19 Dec 2026 09:40:08=
 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--jqPvdS92iHw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Hansaem Wi=2E </p>
<p>Gert Doering has =
posted comments on this change by Hansaem Wi=2E</p><p>Patch set 1:<span sty=
le=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4p=
x;background-color: #d4ffd4;">Build-Request +1</span></p><p><a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447?usp=3Demail">View Change</a></p=
><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447?usp=3Demail">change 244=
7</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=3D=
"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><d=
iv itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope i=
temprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itempr=
op=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2447?usp=3Dem=
ail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div s=
tyle=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I9=
ba8d31172c51d34b16589619a6b91668fa2346c </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2447 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Hansaem Wi &lt;ha=
nsaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;=
razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: op=
envpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Attention: Hansaem Wi &lt;hansaemw@gmail=2Ecom&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-C=
omment-Date: Sat, 19 Dec 2026 09:40:08 +0000 </div>
<div style=3D"display:n=
one"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has=
-Labels: Yes </div>

</body></html>
--jqPvdS92iHw=--


--===============7598185740222206709==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7598185740222206709==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7598185740222206709==--

