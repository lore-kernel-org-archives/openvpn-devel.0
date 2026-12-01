Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AA7606A322
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gmunTUtc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=isoQpbKP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=aSnOkBpV;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=a6N5+tYe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5im/XdZugRbOaZevuyv0yb3800jegdRHvOdn9yYTqyg=; b=gmunTUtcFzGGOQId8gJdA5V1P7
	4RcjlUCm64SV9DUdUITMe3p+mZ8M8Uy8BWDtRb43eRiUJktrIJV7Rin0KLbxzIYWoCIfg4Pye9HfN
	4HaeaSHdD/0aIDFM6HRRC1pJl/EyXm1q+GHcsyCxEs3i3jZxFBhQylEvf7jVOeJqGp8Y=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYRq2-000000005er-3OUr;
	Tue, 01 Dec 2026 17:40:22 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYRq2-000000005ek-1Csv
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 17:40:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TbJkTCZWqPVMwIM81yWcuMf7jw2hjwFMmuT+iQrw/sU=; b=isoQpbKPd7ZbbJd79Hm3+7RR7H
 7i2XdmABdOaItKmi5PoKrSmEf4XojauTfBssgkL3tqJc2kl1kcWs9jiqiQrauQE9LBtVUGlhE9ey7
 AWXXSw1CqNoir4zcjmNd2Xe1q+33ahyRV2fVAVrbNqz7BVLPIHVtIztft1g5Oi27HAE0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=TbJkTCZWqPVMwIM81yWcuMf7jw2hjwFMmuT+iQrw/sU=; b=aSnOkBpVaE0X1DrUAcvAq9fuNf
 ducFFJk33+1H0ZJSUqzMeQ3VzYdTrFJv8GNUnGavB5AF84iZwyAx8YZw7cB74xeTLMUXzjawZXMb9
 3n/11CgfREyAbjhlclU65Vg8NssPkB7lbJ3AnQBqIGVUqJWx10nt27cgG7xJN30XOGFo=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYRq0-000000003n7-3gfk for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 17:40:22 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so124788585e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 09:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796146814; x=1796751614; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TbJkTCZWqPVMwIM81yWcuMf7jw2hjwFMmuT+iQrw/sU=;
 b=a6N5+tYebMnVVtXt52v4zc4TIe6K6+gK6+Eu9eVN2z/aRPR4h4RadhbgIeCQxonn2c
 dOHJz6N78I9nzL+WrdIuQzbFDXD8IYlvrJoExPZAmTnFbVvDWkRwTAFuFBb/QlDnWYoI
 kkXqGVXcmA+bhotuq/nWiqVUTUi2Ubrwjhzo/y27CVX0j+VeAekutsGHX7z01uYErN9u
 ySlT0tQCysTDCuu7dgX/zujyP4pT6IgmHeRneJiF5WW4RphifT3HxXNNurPumBe7BXuH
 4aNsJGaHA0lxgGyEz1HciCYZceHOw8Xq5wPtp+VZoB56+OU4jnBlC8a+ithh7RoA4Rf+
 ZLiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796146814; x=1796751614;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TbJkTCZWqPVMwIM81yWcuMf7jw2hjwFMmuT+iQrw/sU=;
 b=clwp7fn6FXEpwLYTTWP58vP+Zmu/ZkuRrUeQogSDs0ihxuN6z4L/cB2uwy6jSDv1yt
 AWhRaVYWlKi6JkhdsRkVrj2RJ8inpt2F9tbzqCYwr5VYxT8650WQVcSBtbYWJYaY+7xD
 cU3HKkr1vOygk1WlMY4mp2nCLnVtWkicAKXtrPS749bZf0a8A4RJsfcEITyVaZ1cphBR
 ATnXy77dUvM7Z/PaEHlmPgEQMHjOcIKcMhQDDDp1QR1M/3ztYnpkO0gC+69WJznDVNg3
 7Kx+ub24nxobiTrxY4FrUV8p0+DQSMOACkn2aS7NH9xMH5IXpSqgaVdrhcCqGw3VuW1f
 O5zA==
X-Forwarded-Encrypted: i=1;
 AL+hErHliYz63rLQrbxeMvrzt2/hgU+V6l2iXYqRHO9Aq+VKYaJbl2KCkRKLJ5iyWIcc48TyPX7V4X2eWgNNvWGS@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9WfZfzjYL2kXfpucprQevFjP1scnLZz+v6H93mXvRd81Ug/IJu
 0mDEr/IDHsB7gZmLgWutvWqqFJ02KYqst5LsoNfS8AD9F4hlY65FY4Z0QyAjY4Gik320xX7/o2C
 VnHVYAhOcmCZm//3hm69Axoj/E/C9sWsawXgj9u/Oxs8m+IpmXsWVPPHqOtmCVGQ15s4V
X-Gm-Gg: AZFdTZdeAwqeTCJkMehwekNaFjuKW6TWMaZ6ezX6WOtSWhYl3n0L8xAQFQKZWJE+hzB
 vE7SyfK5sEb6ak/yMzbF9pFXvhrT4moQS5CFxieaZbzBssZBMtusupu2X3sfliS4guT6bHz+Khs
 hOXtJytSUrrsehHWmJzlytaS1g39GC2SLkTVPJzvOCmMvFJydh7qjGSZJaqgmnh+Irao3DVQYg+
 IhHYeNxl/N3iAQ8JToh36X7lMd+ZRUi9fAKRAl3Q8TxMdn3H7L/xrjcxL0ylKGd6kWs5dYKJflt
 oWxxaIPF6qo6z4uE2WeJAACvRmdnyC28rchfIRqoAQOxiZZJhSz4LS5iTiSqlteyF5ZxEmvnQgW
 EVDw+A785xM/aZZpbCoBfsomSN1IWY7L5g8PyNxreICswXjh7BDNr941rIEkSJas881f5kMFuww
 ds29yfHeAKIT7zWToE0WhaHgXhzBLnNbOUKLWxgYb4eR3U1H7saL8A+haN1OBgfrEkbow37tEJf
 eQQeKw7ywjfNXs2Tks9cMGC2b46c8TTRkiHNEhVZNKVkoFNjovuS7mtOl3FIB+KaXAj78pixOkR
 FWJrvWSSr981NkU1RJxbRgjsVo3gT3UebO01IlGz/sX8n0stwCRcgP3rQKXBcFBorWduVXWXK1A
 +MhQoWhXJFH+JEF4tKAffK5N8LHhQaAshDN6imfVh2QTAoM0ZmMA8z2pGkTWqGSrfJo/jP3dbow
 +VzIZogMIdZLDWdj+dMga5w1ivDJUbR4nUfXA=
X-Received: by 2002:a05:600c:1d09:b0:4bb:73d5:ab33 with SMTP id
 5b1f17b1804b1-4bb88816acemr828840535e9.22.1796146814001; 
 Tue, 01 Dec 2026 09:40:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbc184d8dcsm172984485e9.1.2026.12.01.09.40.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 09:40:12 -0800 (PST)
X-Google-Original-From: "Marvin Wunderlich (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 17:40:11 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 9
X-Gerrit-Change-Id: I09e55085cde6dbc0040e111a42128527d59832b8
X-Gerrit-Change-Number: 2148
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2148?usp=email>
X-Gerrit-Commit: 382bf29416a23eaff8d3d2a4c4eb37522ccfa7ba
X-Gerrit-Comment-Date: Tue, 1 Dec 2026 17:40:11 +0000
In-Reply-To: <gerrit.1794059437000.I09e55085cde6dbc0040e111a42128527d59832b8@gerrit.openvpn.net>
References: <gerrit.1794059437000.I09e55085cde6dbc0040e111a42128527d59832b8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDU5NDM3MDAwLkkwOWU1NTA4NWNkZTZkYmMwMDQwZTExMWE0MjEyODUyN2Q1OTgzMmI4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <29d8bd363d12de5af9063484d0defa7c7cfe0122-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xYRq0-000000003n7-3gfk
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Implement multiline
 responses for pkcs11-id commands
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Marvin Wunderlich \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: opidopiopi@gmail.com, arne-openvpn@rfc2549.org, selva.nair@gmail.com,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 yura.uddr@gmail.com, gert@greenie.muc.de
Cc: "Marvin Wunderlich \(Code Review\)" <gerrit@openvpn.net>,
 Yuriy Darnobyt <yura.uddr@gmail.com>, Arne Schwabe <arne-openvpn@rfc2549.org>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3912490688614333828=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3912490688614333828==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="BHdU64h6zNc="; charset=UTF-8

--BHdU64h6zNc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Gert=
 Doering, Selva Nair, Yuriy Darnobyt=2E

Marvin Wunderlich has posted comme=
nts on this change by Marvin Wunderlich=2E ( https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2148?usp=3Demail )

Change subject: Implement multiline respon=
ses for pkcs11-id commands
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E


Patch Set 9:

(3 comments)

Patchset:

PS8: 
> cppcheck comp=
lains about wrong format strings
Argh=2E Static code analysis is a blessing=
=2E=2E=2E


File src/openvpn/manage=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2148/comment/201bc32e_893b3f97?usp=3Demail :
PS8, Line 941:      =
           msg(M_CLIENT, "%u,%s,%s", i, id, base64);
> ```suggestion [=E2=
=80=A6]
Done


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148/comment/9eab=
80f2_fedff14e?usp=3Demail :
PS8, Line 946:                 msg(M_CLIENT, "E=
RROR: Failed to load PKCS#11 id at index: %u", i);
> ```suggestion [=E2=80=
=A6]
Done



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
2148?usp=3Demail
To unsubscribe, or for help writing mail filters, visit ht=
tps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comm=
ent
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I09e550=
85cde6dbc0040e111a42128527d59832b8
Gerrit-Change-Number: 2148
Gerrit-PatchS=
et: 9
Gerrit-Owner: Marvin Wunderlich <opidopiopi@gmail=2Ecom>
Gerrit-Revie=
wer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Licht=
enheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@greeni=
e=2Emuc=2Ede>
Gerrit-Reviewer: Selva Nair <selva=2Enair@gmail=2Ecom>
Gerrit=
-CC: Yuriy Darnobyt <yura=2Euddr@gmail=2Ecom>
Gerrit-CC: openvpn-devel <ope=
nvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Selva Nair <selva=
=2Enair@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Attention: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Att=
ention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Attention: Yuriy=
 Darnobyt <yura=2Euddr@gmail=2Ecom>
Gerrit-Comment-Date: Tue, 01 Dec 2026 1=
7:40:11 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Repl=
y-To: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--BHdU64h6zNc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Gert Doering, Selva =
Nair, Yuriy Darnobyt=2E </p>
<p>Marvin Wunderlich has posted comments on th=
is change by Marvin Wunderlich=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2148?usp=3Demail">View Change</a></p><p>3 comments:</p><=
ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding:=
 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding: 0;"><li style=
=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?tab=3Dcomments&amp;us=
p=3Demail">Patch Set #8:</a> </p><p><blockquote style=3D"border-left: 1px s=
olid #aaa; margin: 10px 0; padding: 0 10px;">cppcheck complains about wrong=
 format strings</blockquote></p><p class=3D"blocks" style=3D"white-space: p=
re-wrap; word-wrap: break-word;">Argh=2E Static code analysis is a blessing=
=2E=2E=2E</p></li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File sr=
c/openvpn/manage=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li st=
yle=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148/comment/201bc32e_8=
93b3f97?usp=3Demail">Patch Set #8, Line 941:</a> <code style=3D"font-family=
:monospace,monospace">                msg(M_CLIENT, &quot;%u,%s,%s&quot;, i=
, id, base64);</code></p><p><blockquote style=3D"border-left: 1px solid #aa=
a; margin: 10px 0; padding: 0 10px;">```suggestion [=E2=80=A6]</blockquote>=
</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wo=
rd;">Done</p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D=
"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2148/comment/9eab80f2_fedff14e?usp=3Demail">Patch Set #8, Line 946:</a> <c=
ode style=3D"font-family:monospace,monospace">                msg(M_CLIENT,=
 &quot;ERROR: Failed to load PKCS#11 id at index: %u&quot;, i);</code></p><=
p><blockquote style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding=
: 0 10px;">```suggestion [=E2=80=A6]</blockquote></p><p class=3D"blocks" st=
yle=3D"white-space: pre-wrap; word-wrap: break-word;">Done</p></li></ul></l=
i></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2148?usp=3Demail">change 2148</a>=2E To unsubscribe, or for help writin=
g mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?us=
p=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eor=
g/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schem=
a=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2148?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: I09e55085cde6dbc0040e111a42128527d59832b8 </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 2148 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 9 </div>
<div style=3D"display:none">=
 Gerrit-Owner: Marvin Wunderlich &lt;opidopiopi@gmail=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank L=
ichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: Selva Nair &lt;selva=2Enair@gma=
il=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Yuriy Darnobyt =
&lt;yura=2Euddr@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Attention: Selva Nair &lt;selva=2Enair@gm=
ail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Sc=
hwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"=
> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Frank Lichtenheld &lt;frank@lic=
htenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Yu=
riy Darnobyt &lt;yura=2Euddr@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Comment-Date: Tue, 01 Dec 2026 17:40:11 +0000 </div>
<div styl=
e=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:no=
ne"> Gerrit-Has-Labels: No </div>
<div style=3D"display:none"> Comment-In-R=
eply-To: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>

</body><=
/html>
--BHdU64h6zNc=--


--===============3912490688614333828==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3912490688614333828==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3912490688614333828==--

