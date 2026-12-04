Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3786D606A32C
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=f8wQbC4q;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Zwm4+17K;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Q1t02/+w;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=KuGQRJNa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HZnQaA9sK2xH5DK98PC6/BMVBWI/IxYDvmLIbZjKJsc=; b=f8wQbC4qcc/5SaSSTe4ohLYxrE
	JYqnXFsotI0WRIyhUVrJC2/y8MzxL27y/HxElKEwVaULVmYh9yJCcAF287PbrmDa1lJXHqQbqBxks
	NSVcn4JRf8jX7DaFgXnzjkdg/QRefLB/9PyPltA5MXdz9zBAhuLy0YxVf6i9KVJ+QLU8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZXCi-000000000uj-3BqI;
	Fri, 04 Dec 2026 17:36:16 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZXCg-000000000uc-2yRO
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 17:36:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I6mSnwyWpuWdWscbIhoLIh1PLvDvch5k5OM+EgO8ggo=; b=Zwm4+17KwsibnH07d292QE3GMh
 W0bmbysLNUeC6Uf9TxaeMkNzs2/0KgK1JuuFQ6a6pGR6/j+7tJhqTLwI/DRJ97ZaPCBgsvMI3HyJf
 Wn58NT7xcy/DA22tSPw+2R+RUR+CpBgBSPfATtF+04VDiMlu7mzF59uqyYOmsPTSwIwc=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I6mSnwyWpuWdWscbIhoLIh1PLvDvch5k5OM+EgO8ggo=; b=Q1t02/+wZIVF5A6keinrcj/zid
 gq9CmHUxnPY9UkH2LxizxKl39xfx+z3p63vJdEcmaLzQhpGGpMqR6QOlH5S7eSChGzOeiMLKXoyMW
 d+AsFSVlGpL3+m+1YYROHJwvDAFXPleQI6+nDvMv8sT5tvF4K42HQacoX3ETQfy/HjFA=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZXCe-000000007R0-32CS for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 17:36:14 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4a207b02a2cso9709805e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 09:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796405766; x=1797010566; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=I6mSnwyWpuWdWscbIhoLIh1PLvDvch5k5OM+EgO8ggo=;
 b=KuGQRJNa7FojeWy5f8yRfs8We65aGj/bcn45ykFIoYSqPbyjU7eIZ11C0J0OVAaP/X
 SXnBLCQFFXVT902ZZ1AVCxS5/bJdO+g5adYaAQ8ul4DdKSa7UlE25G6RL7auRaGQGlmr
 FV4NyappVuIuWqLjnhPZxmxsAHXcvAlqCWsqCTMhhL7yqrPRHIuQKt/tujhlA8i6E3CF
 /1m0ZBFI/uANil3BOufjaYyG0aitcvT1tgrec6kkbChKxW/5IsdZuyNuYacZ5cOT1fp/
 xjviqHhP+qWpNMklmQHRVkJ8TgyCgHiIVKD+P25p3s17cBOyADW+Q46LE4lPgxbfP0+V
 llaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796405766; x=1797010566;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=I6mSnwyWpuWdWscbIhoLIh1PLvDvch5k5OM+EgO8ggo=;
 b=WQepvW7s45yzrYxtPTON5bhjqpsBqEGm16Ug6NuTmmDishmZaSzk1enGf72N5rzCVb
 mlOsCX8pAkiHA/Hlfqu6pXfSShF5+iAncVxp0KRqgBCvqHoosfIUCdc6Uyp3aLmVW2JY
 BC/Retdi6/+g/FbuKDUUTbqDs97CB6WwtnJnMU5yGR40U5vbl+VpqVxasil5OEEZSqYY
 3qROz7EbAoT6ipV92pHSAoQW6qjjZ4rIkFzfXbHNiBDgOHz/jeZRsaekxDFkcKhTUzYi
 ybKqLtrReIY/K6oXAhkGy944hTVVenHk/bgVuiQGW08RAHAc/0ojeyQ16zjb21SeNtvd
 CdjA==
X-Forwarded-Encrypted: i=1;
 AL+hErEy8tF5vbROV3KLEAdxPSLHqMCagLXKP6sNPsULz4qARrB5L1vKI7TnmKXudssx7DwS1cbh+BKP8Oq945R5@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8kr531To/EDJCxyGy8Ukj8EzdqVpwD3lUIWG5FbEN5O2DBXFet
 CsuosxE+7DOVJEw2N3I5mcg9xCcKEAoUhYxFtOyEgfduUMZ4OHn72WjacIjoQYdkJ+fJSbt2RgF
 ggYl3/+y6EZWMYGmuyLnGfRGDo5CeeFXonWLhw0viUIf9YEuC+AKDFn40DhgHLR+juFmJ
X-Gm-Gg: AZFdTZcdxJXkjY/2nm4bhXgwCbVFbpsX/8hQpn8HIRQVXx6aO667PbG77Q77wVd48Of
 DYY0TO3sZNFs/wOytcoA6TBFJoSyNiShPl4LBVEXf1HA9gO52u+pwwsAq6ZSkxH2jd7v0GhqZti
 rBfOVC3E0Zyt0KNNtHNeYAOPuMdAF2ceZye/79IwJ0OW0HpdQvu4/fOI6O5g4Yzr1xON+dB7y29
 Ayp6hgeqiE9pyzwYi7djVSD7rzs1nVlDE4oYMluktXlfwAGKUEptSZQ2QC/qmEFw5JyG55nc5HF
 SUC4FNZf8JqGHety4MdKK583LCFb5WrXN4vVVhS+A2jJG4Qf4elOcAqa3zkJx1xHEZPkxvXCQvo
 M93P0lOookWOldC4Q0I1tqh2N3E6wnsUS4q0eJAOb5dZmePAmUXKDpb/kJouYK9uwi071KgZtFO
 wxu+Afn/7LqGhhXIWpUO2BcmwT44xL5/WdaWDykmN4zlWtK+xmU+Co/8ieySzwVRByCuXlePvdQ
 81iIj9qVEmGVYGrN22ARpVymYdK0MGYwsXoK2qRcUfVDUWkqn1wRoCt4/Rk5FwNFiq6KeLyzfhJ
 37OceZMjQSSD5NdmEvcj5WaLIyxtm2l4B54DSZ85V3wKnubTo/M+s5qE+RRJ874KKgT3qeFgKOx
 o8ggT8tMUb6Rt7YAt/ObSv85UhQ9HuzryWwPWgw5k/a9ZFrv5mk/sVLr3rXrZLfV9hXQAuM+uJH
 1/zLah8l9Y7qf+Bg==
X-Received: by 2002:a05:600c:4712:b0:4bb:e561:ddb6 with SMTP id
 5b1f17b1804b1-4bbeb8bcf78mr59740055e9.6.1796405765748; 
 Fri, 04 Dec 2026 09:36:05 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea09a089sm127964225e9.1.2026.12.04.09.36.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:36:05 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 17:36:04 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 2c818dcdcf93aae892568fcc86df6d93bf837342
X-Gerrit-Comment-Date: Fri, 4 Dec 2026 17:36:04 +0000
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <d7d37bb89a5995d8fba33f006f27102e49d66108-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZXCe-000000007R0-32CS
Subject: [Openvpn-devel] [M] Change in openvpn[master]: configure: add
 compiler and linker hardening flags
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Aravind O R \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: aravindor@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Aravind O R \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0165234510155758582=="
X-Spam-Status: No, score=-1.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0165234510155758582==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="a7mhVA1VRFc="; charset=UTF-8

--a7mhVA1VRFc=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

A=
ravind O R has posted comments on this change by Aravind O R=2E ( https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail )

Change subject: confi=
gure: add compiler and linker hardening flags
=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 6:

Patch set 6 is patch set =
5 rebased on master, with no other change=2E The ubuntu-2404-mingw failure =
on patch sets 4 and 5 came from their base (a3e4eca3), not from this patch,=
 which only touches configure=2Eac and Changes=2Emd: the CMake mingw build =
stops there with four -Werror=3Dsign-conversion errors in src/openvpnserv/c=
ommon=2Ec, which 3f5d230a ("Cleaning up Windows error handling for sign con=
version") fixed=2E A local mingw-w64 cross build with CMake fails with the =
same four errors on a3e4eca3 and on patch set 5, and builds cleanly on patc=
h set 6=2E Could someone set Build-Request again, so the checks run on it?
=


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3D=
email
To unsubscribe, or for help writing mail filters, visit https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-=
Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I8fe2cbeadde3bad21=
85c4cee824ed2fe307e29e2
Gerrit-Change-Number: 2213
Gerrit-PatchSet: 6
Gerri=
t-Owner: Aravind O R <aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lich=
tenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-=
Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date:=
 Fri, 04 Dec 2026 17:36:04 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: =
No

--a7mhVA1VRFc=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Aravind O =
R has posted comments on this change by Aravind O R=2E</p><p class=3D"block=
s" style=3D"white-space: pre-wrap; word-wrap: break-word;">Patch set 6 is p=
atch set 5 rebased on master, with no other change=2E The ubuntu-2404-mingw=
 failure on patch sets 4 and 5 came from their base (a3e4eca3), not from th=
is patch, which only touches configure=2Eac and Changes=2Emd: the CMake min=
gw build stops there with four -Werror=3Dsign-conversion errors in src/open=
vpnserv/common=2Ec, which 3f5d230a (&quot;Cleaning up Windows error handlin=
g for sign conversion&quot;) fixed=2E A local mingw-w64 cross build with CM=
ake fails with the same four errors on a3e4eca3 and on patch set 5, and bui=
lds cleanly on patch set 6=2E Could someone set Build-Request again, so the=
 checks run on it?</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2213?usp=3Demail">View Change</a></p><ul style=3D"list-style: none; pad=
ding: 0;"></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2213?usp=3Demail">change 2213</a>=2E To unsubscribe, or for hel=
p writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sch=
ema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http=
://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: openv=
pn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div st=
yle=3D"display:none"> Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe30=
7e29e2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2213 </div=
>
<div style=3D"display:none"> Gerrit-PatchSet: 6 </div>
<div style=3D"disp=
lay:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@=
rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Fran=
k Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:=
none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet=
&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt=
;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-=
Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Comment-Date: Fri, 04 Dec 2026 17:36:04 +0000 =
</div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div styl=
e=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></html>
--a7mhVA1VRFc=--


--===============0165234510155758582==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0165234510155758582==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0165234510155758582==--

