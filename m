Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36E8606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=WambhEoG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jGHbhs1F;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=hkDBOCM9;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=hEz0amOm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ote/LTAvAzSYmdEigQ77ipamDtfWBrEP8jkeGnvLhH0=; b=WambhEoGKAKV5Cu3q9gjVndr5k
	1hqf3rkyveMBwMvXE0PTENQArh4y8j0PxArMjRcd03oyUk7qsyYgi+/ySc+J7D+kfxQyCCXsMhWHm
	evsBGrvOwkwOv6PIVXulAddRzYCf/eIXRZnKedBh2blNouaW9HRdJ/jAp1hCrrZTixsM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYLlt-000000006WH-1n0B;
	Tue, 01 Dec 2026 11:11:41 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYLlh-000000006VP-2hrO
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 11:11:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=w1VNTjNat6DjgQsjPctyvZ6ZmhR8Ke+5CSoBp6lkAgo=; b=jGHbhs1FZ99haiIsZfsctbsr87
 M0H8Y3QJNDlMpgI+x/rFvpAkHWeS7uL8pPFvJc1XR+n+eWH9bBQpvQXgjgfZYKXI+WAnCv61LOyCi
 xJ4FmWGzwxwzMSWUDHTDPO0vqeC6d++HnGMJkRCmUufqkMAWr4ErePAVkJORKnoLAXd4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=w1VNTjNat6DjgQsjPctyvZ6ZmhR8Ke+5CSoBp6lkAgo=; b=hkDBOCM9rEMbug2F+Yfua4nKtl
 o9hOSykHvcBgM2YOO5h+x0jBuAT64k8f1klS7mFy9dvWdZp6WU8jYArYvLHTZQHZbZKo4br4EE+5Q
 UCnaLC98wk9/TPX+Muqyk2yXVxNVjGF08XbUFI0T4qKFIW+TpTSQXgaPfHpNX4poocBE=;
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYLlZ-000000001OD-2cwW for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 11:11:25 +0000
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso106910815e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 03:11:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796123475; x=1796728275; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=w1VNTjNat6DjgQsjPctyvZ6ZmhR8Ke+5CSoBp6lkAgo=;
 b=hEz0amOmuuj7eqCcS2EXZSst8UPhYSyY2uZWFctwdRcHvT/YyrUiXjqj55OUAZ7cSb
 rht4H92CIIZ4Ni7H7AbQnaug+v0Jksktz0/BR4pfjj2FOlVAm121FqZsdQ50Wj/cRo/M
 Q6UZCOfwMIpDklzTan0F6wHCudEMtAkCVZ094hqFS5J+UeVxqo+pzcFBgQdn8idzHuy5
 xhRgvpVf09125i6PSiGsIBL5gU9IDylTRx96FQyPMpWweTIllg+N27T9dflhZYaoNTCd
 uvxHtH+h2cpKHXjuDhioNbc3lpNXxh9nRCDFCGet4XwM6XJ/7DF1S4cK3NCqhcuxxHQB
 WbPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796123475; x=1796728275;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=w1VNTjNat6DjgQsjPctyvZ6ZmhR8Ke+5CSoBp6lkAgo=;
 b=1QFbf45iwGUb9QGG6bo8LiWM1d3irnn32PJ9aTWgdHUx7ldSgnqnCaE+qyclmK7frK
 oKTMlL96aMuDKzQ72oq/KZryLtD0AkHeL1OUntZ9gVOj+h+iIUqpPSnN9GQGwsfa3JkY
 BKlqphdsuq7WMpAROXDWiTpQzbrQA/F8J8QyEJ0lmRol2Rs5EkiqoB5hKEZ9EFNzlzFh
 XvlmEwrfNDtNlNTCcBv0IwhMsYqUBf6svNFicC5AuCoM2LX4BpCmEhWiQp54ut0KVniT
 OWwobQzikGGdbcUBGjUrA2R3eL460GIpHWU2vGzl8XNKWKzTQrVNf7eY/M8nwIE158mq
 Ls4A==
X-Forwarded-Encrypted: i=1;
 AL+hErHy8pXMb0ge08DMwplzvzRryBZXGzO2DQXNc45etjvu0CTcw3r5P/ESsDoFerXBO5XLwALTvtlwFE1AJBny@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/PUS1GSARM2nzx1Ku5NAHOjO3vZV8fKKhJwVVfAdJA2xTLp3Dr
 crbzAaWOfIu+FYJb99ZcJSxRtyw2dEix8YKbue+Mp6mjXWPE8ycyc2+/NtLCf8yXfRKQijR0L/M
 xFKX9djJxWWMUI0pLdT3UmO//cTejS1QCv8Wbhn7C8FEGTL9M3lIUiFIJKJbL+cFEbjKD
X-Gm-Gg: AZFdTZdCMbcvdFqcPblf8Ggg0B9N3YP7xfGJIYXM1XIrVanPg8KxpiR2N9fpjX8pxJG
 vZ0Kikj3bZHjgnZ1RT48jettm22+ODuJeIBIYtCWZOFQCTrr3DnVcHzlFSmP2VMtKMxyymvh7ed
 ARw2tm7LdQNI315Nj3vmO1H0goowSotTYPEMp94pWKpKBDu+JIf7TkKsMBE8ocGe6yqdrBhkktZ
 QwARJF2lGMQ4k9X90bPyHwBFZ6MCPqFO9aHKsNeSsWiZUO6OqVs9LgTi/mQU6s726pgvfTytPpc
 6jfvKTU5F6wKtbC8VIqiVnFcADvsOK0cdUeNWM0v9XXNZi1rqlFNEwZ/cD8sZDejHKBx6YnrmhT
 n3TvFY3YbyZehpwyCBb59kNR6Y9rmEiHVJ3OqF/ytniF+CF/6DqHYe9gmewtrmPMH1HsfCNnL/z
 JlvfVViD6Jma7rSVRruEz+yEkd4I/QSnG3mWXMpPeO2/JPGtak7aHzwSqaEyxqTbfM3MA2YGuVg
 +8YGsL5Ji3wP0Rgmqtw/YtLmAEfRaBSsx/VhFN1lh1g4/hyRMGdzdnuwa6/913yx1sMM5GQDpKM
 8uHY9UUOuXluc+L3YpopgYFBvvrnLz7B9AvZuxu4OVWg2C1Wa0ibwdlCsLSB1Vpf8t1M20e4oZn
 ku5LXxgDQSEgFpIKLm/IEzAvVNpcuPZ+Y3WclbWI0Qj82KHIQwCdzFcHWnPRF/7TwzCV3y2Q9CS
 UPJCWEykl7cljSzA==
X-Received: by 2002:a05:600c:3b99:b0:4a1:777b:8a12 with SMTP id
 5b1f17b1804b1-4bb8880b984mr832512495e9.14.1796123474881; 
 Tue, 01 Dec 2026 03:11:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b3a7sm1117969835e9.3.2026.12.01.03.11.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:11:14 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 11:11:13 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I5847d602a024044d9109f521de7885d55d28a968
X-Gerrit-Change-Number: 2349
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2349?usp=email>
X-Gerrit-Commit: 2c7a29678dda2b4d3d91415d2635c007b2cd2a44
X-Gerrit-Comment-Date: Tue, 1 Dec 2026 11:11:13 +0000
In-Reply-To: <gerrit.1795675637000.I5847d602a024044d9109f521de7885d55d28a968@gerrit.openvpn.net>
References: <gerrit.1795675637000.I5847d602a024044d9109f521de7885d55d28a968@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1Njc1NjM3MDAwLkk1ODQ3ZDYwMmEwMjQwNDRkOTEwOWY1MjFkZTc4ODVkNTVkMjhhOTY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <dafd6751bd03f18748c8f4dce35c3513ff314072-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xYLlZ-000000001OD-2cwW
Subject: [Openvpn-devel] [M] Change in openvpn[master]: dns: restrict dns
 var names and values in the updown runner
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
 openvpn-devel@lists.sourceforge.net, abcderyscreenprinting@gmail.com,
 heiko@ist.eigentlich.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Deri Haerudi <abcderyscreenprinting@gmail.com>
Content-Type: multipart/mixed; boundary="===============3536215360471926364=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3536215360471926364==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="1GVNxvSgXeI="; charset=UTF-8

--1GVNxvSgXeI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Deri Haerudi, Heiko Hun=
d=2E

R=C4=83zvan Cojocaru has posted comments on this change by Heiko Hund=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2349?usp=3Demail )

Change=
 subject: dns: restrict dns var names and values in the updown runner
=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 6: Co=
de-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2349?usp=3Demail
To unsubscribe, or for help writing mail filters, visit h=
ttps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: com=
ment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I5847d=
602a024044d9109f521de7885d55d28a968
Gerrit-Change-Number: 2349
Gerrit-Patch=
Set: 6
Gerrit-Owner: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Revie=
wer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Deri Haerud=
i <abcderyscreenprinting@gmail=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru=
 <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Eso=
urceforge=2Enet>
Gerrit-Attention: Deri Haerudi <abcderyscreenprinting@gmai=
l=2Ecom>
Gerrit-Attention: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit=
-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: =
Tue, 01 Dec 2026 11:11:13 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Y=
es

--1GVNxvSgXeI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Deri Haerudi, Heiko Hund=2E </p>
<p>R=
=C4=83zvan Cojocaru has posted comments on this change by Heiko Hund=2E</p>=
<p>Patch set 6:<span style=3D"border-radius: 3px; display: inline-block; ma=
rgin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span>=
</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2349?usp=3Dema=
il">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2349?u=
sp=3Demail">change 2349</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2349?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </=
div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I5847d602a024044d9109f521de7885d55d28a968 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2349 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 6 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Deri Haerudi &lt;a=
bcderyscreenprinting@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Deri Haerudi &lt;abcderyscreenprinting@gmail=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-Attention: Heiko Hund &lt;heiko@ist=2Eeigentlich=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwa=
be &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> G=
errit-Comment-Date: Tue, 01 Dec 2026 11:11:13 +0000 </div>
<div style=3D"di=
splay:none"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Ger=
rit-Has-Labels: Yes </div>

</body></html>
--1GVNxvSgXeI=--


--===============3536215360471926364==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3536215360471926364==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3536215360471926364==--

