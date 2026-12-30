Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B728E606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Pgt78d3O;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=DuXAxA23;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ZY169gLr;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Rf8BF26p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ipspd7G2D3ilpTzpM2Wl4uvAl/cQiKqmublszIKiJAk=; b=Pgt78d3O0pFrsBUmuNXhMP0i0o
	dpP4LKauwSOzTmya1RlZy4yeEc1BzgaDXVaM3EGSEOZi9COmBFrgybRzI/FrGARWj5N5N6MceffEc
	aj8dmUXnJHg0Qdy/bwt1tbIG7XEJZ1RFBLfpd+0Zsq/G8q8GBOfeFyXEvydLLYzurPio=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xivZl-000000004Pc-3kjS;
	Wed, 30 Dec 2026 15:26:53 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xivZk-000000004PV-2rEt
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 15:26:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wuLMuNJX3oK+eU4bDM62HyJzhmu8KlW0A4zdyvq06fk=; b=DuXAxA23bjxLQg+RL0qKG1QqWO
 aEJYmdtTJxghGf2tmf/lFXX3SrERkZX4TVNlX8SJVis+mqNqRKRm3cBYUUfqdlsLoFg503KzRT4+z
 HzhqB7JQfcJXG8r1il1KZeNkycgnZ7No8NCM2yPXj5zWw7wtGGwFqFRyG6fmxk/QULoo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=wuLMuNJX3oK+eU4bDM62HyJzhmu8KlW0A4zdyvq06fk=; b=ZY169gLrLWx7RJx4PYoPp0pNAI
 IwNwC3fiJQiT8xT3fT7g2ttbe1AJRSRdHmYCz9VJCxHQ/t0XgVCyZyZAj5x9ohU4vDtSoYm79uxDp
 mJAYGlY1pJyQkcKBojNOmw3FUNRAE/8j4xIigDLZ0Ko0HDmjSUYi/BwepW0R5cJe+MKc=;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xivZh-000000005Rr-2B1e for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 15:26:52 +0000
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so50645055e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 07:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798644403; x=1799249203; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wuLMuNJX3oK+eU4bDM62HyJzhmu8KlW0A4zdyvq06fk=;
 b=Rf8BF26pqS2/gNbXDS15b7YTeJBAE8zMo2Q3+MGXDijtibJaLBuqnlsjJvIkM7M0Ra
 tS5DXU2AWMliXD6yh5WgVHYt/iTB0blaDXhdvEZMaUtn+7DSwKP0zUH3tSnlogCQiBGV
 4ZdZDepUkwU2FGmjTtTqpeiTx03uHyOClkyjRRyfQB5t3Y/2pEfZ+M0zpfujHgQGKwGm
 u+vdhFCMkTL7W/0zCZFp6FU4jaJIRZiODhXzqc1dlP0Pl+4y7kvUa4JMI4MaBkZRCCRO
 uOKiz7jbzXqXZbkD+S223GvQuNV3c/v2s8iIbtqpXpkXl42mz9pQdGDKfplgVKx0TDA5
 +6JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798644403; x=1799249203;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=wuLMuNJX3oK+eU4bDM62HyJzhmu8KlW0A4zdyvq06fk=;
 b=TDEDtGwuFR+6MUTJ8xv432/e76fw4Mc12mvHbv9LgQ7Vhj23Md0WLZmuFgEwJXA3Vj
 A8Oh1j4pe+dYEIgb8hy2z54n3+pWaT0lNEtOLZ2Jxr3BT+1u407O/R9iJmJfwL8wQH8X
 8z7YEebu+Q0kfz5CTb7aNQXOiLB2OJ3klqqZ6++JkC5gabUIWdf3vP5SjJ/meDusJjFZ
 6U8XZYz0wz01wQCp0wyTYfrQ5qsf9cY+jJDSyzrdXihsUARlfT5xHSK68py3ZWMxMh0C
 eCpKz1u29rK8xnWv1AAC9JTKXXD61bDNx+AzG2yRlJUv6MXgD62FCOPPEL03Q/zeDWpO
 F4KQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGWkA9ZiesMb+w4N2iZR2le0J4uOAB1RPSogzuHJ0joOkF02ZXes2negeOuRrNiMVMmnHMIMbqHoGIvioyK@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFbILk2tvt0Z0H6JeLs7z73GJIGvwTuYIoyE6ZmFF1riieNvp/a
 DT8JP+Tb9T/hHQUK/5xJ508G3gaNKthhc1T2XEA5agVIBWdIbHd9DEvanpO77DeYjKAuW85l5x3
 0/pLIoqcb+Qe9kcitU8EU71vKnf84XzhqaLGLYX/KH+jFU41XNJFbYZ9TrtwhNn5eG2Sn8v08o4
 pAA616hg==
X-Gm-Gg: AZFdTZeZcl8e5oXBH+hhI6/y3qUPS9fgKlMS71DJQrp5bLQ/HTLC1teDWELRCipJg18
 joDAMye4z/rBS4bfCgNPxhSWCFwZYq6a2ciW3EmKitnmohnQIbzXkIV3Bwth8OQ7k3Py4LBUwCs
 ApCnfqCPhJoRnAn1QVPuB/b9UwbEepiXd70gPmd5CXTRzC3ySPYXWGvDBlJcQfJ50aPFWoGcUtf
 Fg/8JdflUt4D5mmhaMBqzPN0aeYQmu83BhH1MaLBzdcm6LD1tYmFIEt/IigA1uYbzhMw8kcZAYu
 c5SBeVwJFYJBNaGaF/BEC/7eGzmckpwPnBa97hIapBl94ZH2gzrUoHUV6JRHQLfdvM+y5hRvx9J
 /e5Phgyl2hWcwqcc+GdfrJSy4N/u/AzOv6sge2/XOBF4MEehkuq0ir4eI26kCItsmhCy8vvr4F4
 YWNEWqXiDdzj21ta6jXDY5tOa7sJEsn0tpNKNxH/pMGCgF2JPL4NDuYm2Zh4a3n2X8URxpTs3As
 LEY64dha7d3ghd+jR9D4oeMUqIrP3gfd+CyxjkYLMZB+DYglmR/kBoz63g0fpdeHVzpA0wPwU8k
 VUYiK9vTYI+FJ7kmjcWnW6Dy+FzcxVNI9ekLe9OM2viVvj3/GRPeN6oOGtQaGiulTHOT9K0WOAS
 N4gGe9I88PbBZAtaXYz3sCV9y1hBLsk34FInUAA9UBPPfU0a5xYYDNpWbmQAIiyNpoxLoHcyOsp
 ZTKmEVMbNCIJ9MmgyxvNiSGr8kE7Mqb3bpvrGyXyP4bq5Z9dyevVzHoD6ygsU=
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id
 5b1f17b1804b1-4bdcf8b091emr431554065e9.24.1798644402718; 
 Wed, 30 Dec 2026 07:26:42 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda3a8ccb3sm17675055e9.1.2026.12.30.07.26.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 07:26:42 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 15:26:41 +0000
To: Steffan Karger <steffan@karger.me>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb
X-Gerrit-Change-Number: 2513
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2513?usp=email>
X-Gerrit-Commit: ae607426be58f59edcceced01f8c9950a1e66d28
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 15:26:41 +0000
In-Reply-To: <gerrit.1798639605000.Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb@gerrit.openvpn.net>
References: <gerrit.1798639605000.Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjM5NjA1MDAwLkljYTdiZjZiMDYxNDVhMmZiOTQ0YWU2ZWI0MDc0MTYxMWQ2MGUyZmZiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <05f578aa207a60d923e81fbee9364d018932d9d8-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xivZh-000000005Rr-2B1e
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
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, steffan@karger.me, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============7622860481033947273=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7622860481033947273==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6ALbgd0dt3o="; charset=UTF-8

--6ALbgd0dt3o=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Steffan Karger=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by Steffan Karger=2E ( =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3Demail )

Change subje=
ct: Add a security policy and threat model
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+1

(3 comments)

=
Commit Message:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513/comment/cd=
d9d81f_06795cec?usp=3Demail :
PS1, Line 21: Change-Id: Ica7bf6b06145a2fb944=
ae6eb40741611d60e2ffb
I think this is missing a Signed-off-by?


File THREA=
T_MODEL=2Emd:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513/comment/6ac1=
9684_5f373fbf?usp=3Demail :
PS1, Line 27: * crash a client or server
Are ha=
ngs and resource exhaustion included in / implied by this?


https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2513/comment/fc6cabd2_013b4b67?usp=3Demail :
P=
S1, Line 85: the interactive service on Windows=2E
Should we add "or disrup=
t the connections of other users"? Local DoS is not covered, I think - or m=
aybe I'm just not reading this as intended=2E



-- 
To view, visit https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3Demail
To unsubscribe, or for=
 help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?u=
sp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-Bran=
ch: master
Gerrit-Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2ffb
Gerr=
it-Change-Number: 2513
Gerrit-PatchSet: 1
Gerrit-Owner: Steffan Karger <ste=
ffan@karger=2Eme>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: =
R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <open=
vpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Steffan Karger <stef=
fan@karger=2Eme>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg=
>
Gerrit-Comment-Date: Wed, 30 Dec 2026 15:26:41 +0000
Gerrit-HasComments: =
Yes
Gerrit-Has-Labels: Yes

--6ALbgd0dt3o=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Steffan Karger=2E </p>
<p>R=C4=83zvan C=
ojocaru has posted comments on this change by Steffan Karger=2E</p><p>Patch=
 set 1:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 =
2px; padding: 4px;background-color: #d4ffd4;">Code-Review +1</span></p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513?usp=3Demail">View=
 Change</a></p><p>3 comments:</p><ul style=3D"list-style: none; padding: 0;=
"><li style=3D"margin: 0; padding: 0;"><p>Commit Message:</p><ul style=3D"l=
ist-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"=
><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2513/comment/cdd9d81f_06795cec?usp=3Demail">Patch Set #1, Line=
 21:</a> <code style=3D"font-family:monospace,monospace">Change-Id: Ica7bf6=
b06145a2fb944ae6eb40741611d60e2ffb</code></p><p class=3D"blocks" style=3D"w=
hite-space: pre-wrap; word-wrap: break-word;">I think this is missing a Sig=
ned-off-by?</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File =
THREAT_MODEL=2Emd:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513/comment/6ac19684_5f37=
3fbf?usp=3Demail">Patch Set #1, Line 27:</a> <code style=3D"font-family:mon=
ospace,monospace">* crash a client or server</code></p><p class=3D"blocks" =
style=3D"white-space: pre-wrap; word-wrap: break-word;">Are hangs and resou=
rce exhaustion included in / implied by this?</p></li><li style=3D"margin: =
0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2513/comment/fc6cabd2_013b4b67?usp=3De=
mail">Patch Set #1, Line 85:</a> <code style=3D"font-family:monospace,monos=
pace">the interactive service on Windows=2E</code></p><p class=3D"blocks" s=
tyle=3D"white-space: pre-wrap; word-wrap: break-word;">Should we add &quot;=
or disrupt the connections of other users&quot;? Local DoS is not covered, =
I think - or maybe I&#39;m just not reading this as intended=2E</p></li></u=
l></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2513?usp=3Demail">change 2513</a>=2E To unsubscribe, or for help w=
riting mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=
=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://=
schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2513?usp=3Demail"/><meta itemprop=3D"name" content=
=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Message=
Type: comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn <=
/div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=
=3D"display:none"> Gerrit-Change-Id: Ica7bf6b06145a2fb944ae6eb40741611d60e2=
ffb </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2513 </div>
<=
div style=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display=
:none"> Gerrit-Owner: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rf=
c2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert D=
oering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> =
Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
=
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lis=
ts=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Atten=
tion: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Wed, 30 Dec 2026 =
15:26:41 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes =
</div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body><=
/html>
--6ALbgd0dt3o=--


--===============7622860481033947273==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7622860481033947273==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7622860481033947273==--

