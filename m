Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0DC606A32F
	for <openvpn-devel@archiver.kernel.org>; Sat, 19 Dec 2026 14:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=NmnJ/r69;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JhQFtkVO;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=LK3ycrLS;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=hD8QKVAg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8bza9HwAaDqMN0bKsdJcBAG2MI1u0GanaUjd+sWiGUY=; b=NmnJ/r69Xm70W+ARbrTHc70owY
	tSjToonJn0nfzbrCiFes8E2B8VtceeXNxkEA1G/MvKQPP1uRXU5dF5+PSiKHAKFLctiBNbT1WD63G
	zaKjpysab/gj3j4RvXdrNUB64P77njZq8Pco32xfjlXlgWuhsG5LvL+hFAxdbbQPI4nw=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xevA0-000000001yL-0rZO;
	Sat, 19 Dec 2026 14:11:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xev9y-000000001yE-3Xbf
 for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 14:11:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bnwHh94jWeoUgtjCSTxDf/3FNNGLqSvG5TU+8TA0+UE=; b=JhQFtkVOG5aMrBHGDZCLVfAZHe
 T8F/+wmzCjjd8ULxSoPLJXQQcNfXcZBV25WzaNgQdrOGXWxoO+GFhlBfleAzGUGPDWU7rc5Ph2p56
 jmOmYRL/whZ6pnbgx7F81NF1OulCHgpWBA0BkBBWR+Yg65ZuwZiXRwE8fLfo4gMT4Z/M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bnwHh94jWeoUgtjCSTxDf/3FNNGLqSvG5TU+8TA0+UE=; b=LK3ycrLSkOREWcLo2FuVsxyERs
 bC7fNnm1Kp5tOJ6MAgnuioa8nJ7Mrl/4fFYubEN5EUjyeM4uI6tDZVmxFSqRjvZtNNU31/1Z0Z0On
 uXtB/F9CEtzwXUMpgny4o282+epnIWwqzK4fB9RK01XuwQvAnXzHCgIa1Em5fGWpAtP4=;
Received: from mail-wm1-f41.google.com ([209.85.128.41])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xev9y-0000000072D-16Qr for openvpn-devel@lists.sourceforge.net;
 Sat, 19 Dec 2026 14:11:42 +0000
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bc3442ac14so16345325e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 06:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797689496; x=1798294296; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bnwHh94jWeoUgtjCSTxDf/3FNNGLqSvG5TU+8TA0+UE=;
 b=hD8QKVAges4F6xMAt3EekKwHIOsFd7SerVrdt9ppmbu+4Ctu0ElzJBuib3v6SQsKy9
 p9ohMQzFaJnSxvipB6xSpdzZuLZQLgceqraFNVLCU/OEMO1XTTUUz1S+TMZcfFCmg+5O
 XKVdLKxAONel5LqdcDP9frdI8MeiioHHEps2hZjmM84J/VU3cWpF7PW0t34EHMODZ3W5
 bNw0Mch84EhMf4RWjX0gTafWsd0PeSVxU4ftbK0BSGbjoaulosQnhNBZkvlAQFRk63je
 PeX1apxgbEMGN9qtz9DtvHPVW8vLEYAGP4YufxW5Nh57Wwp2mieFTC6OhwpnVgJ7cWfx
 7dgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797689496; x=1798294296;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=bnwHh94jWeoUgtjCSTxDf/3FNNGLqSvG5TU+8TA0+UE=;
 b=hAA8FM13O0eHgCj2BZRgGQ6hebI6TUNiqDgtF/fYOgkqVpZCMRQclsEZ1EkxsFobeh
 86VfxLwzfypkCEeil56xY/mV96ZO/NatsJgtpiY2HPbn9XNwxiRIBZgdIgESiD28a4HZ
 qrHNGOglSHPJaqlqUK3qmLPP6JqTIDX4VVW+mi7bKOc1UUk46ciA4YFH60oJ3TlIQt+E
 uGVT3JGn8K2uDfRybq8U1jSVSpk/pDadxStWR+GmnbY9l8sXFapfR1FVV5wt75ygBXKK
 kWxiEWY6K1NV+k3Xqpa70ZoPVznAOU22v9gl18FXtACrZ96Jp8J7n6QHD5ZoWHCT9TXo
 rqfw==
X-Forwarded-Encrypted: i=1;
 AL+hErFh1CPcX2m1GNWbePvAci1u47XhBghHSHhRoQ496vjUAah7t1hhazGStJkEu5EP2DIhG76TBDYcKJJ3ltYr@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEqndncaSrVKyEuDjmxHx1Fvfk+njl8svIWJm9bpxjfALVVOwva
 NQDaP/7ErE1E+ODOG3PN0R3EKiSbM82ReT75xprHyjOSS1FPyW/gEQQfjD8s2TCbAxwgUrsZR7B
 euX7Jfqe/9dF8OJoZviZDZPjyPTHCLBkUnmvry2GVftR+vCHQ5dnOieQPJN426i8ubQFJ
X-Gm-Gg: AZFdTZfSOGPRojk/uUFM5TuUiLaAg0BUmWHjUGtLphQj8ILIWTvKymDmr2e1S0rhZnG
 DMCGPLHIR9dTiQLNFnhqJxwZO+UWqFVuPwzSeYiE5qVHIF6oYyMTooLnn9e+cuEas99L5QBeEqY
 v86ibOxvRmnK7Q8+iF2xjDYeaseH/FUKChXQ/tKLWWFpqFcdjq5p9+tM5Zq0c9gAMTImvXgkHIB
 QSTPMZnmUJ5d0t1Jn9HShYNWbIST2i1RPxMlfWJTvnlQqKMANnoAD8aQZgUSQNX/kaTYPMVR7S6
 t8Rxch6iq5wb6FuCib9prLAWwi6WAJr7eOzMOGkWEIGjjLZePaA4kBuEuQShVMQ0iFYlm5v4Pva
 RerJV49ADbtocUXv3WIJbsoaODtbMzDsSxdceCT9HVZAxQuJDl3v0gHyMSpnR4p/A3W0E1ec3pa
 zk7/w36Bd5hwXcGFM2mMJLUD3zyesKTOZ4txV5ug7t7jXv8MnIAvnKEwdocB82eQzzGmg5EgH6X
 Yms1JW9kof/FhSng7yGrAZ7rK/rHuoq5uikWGbTL360QMIUEZVbgzfnsuCafTJGzjOshPQPyjcn
 aFB3y5tKtNilcBS3NhpKVspXhd/Zxv6/DkEtVYW3P0DvryZPgRykqK3RErUtZ95p38APPPZeJ2n
 4HYQjasPlFPOwECGK5nRxcUp6nfFjHKJAgNS0EEKfl8nHOFoDnIhJ53TOZBb7mvoFEDZH3OHgD7
 ErTlWvZvoOfD+oPxZnoY5zjfgZHIzBLZfV0iCPcQ==
X-Received: by 2002:a05:600c:34c9:b0:4bd:84dc:6b53 with SMTP id
 5b1f17b1804b1-4bdb254beb8mr26739805e9.10.1797689495485; 
 Sat, 19 Dec 2026 06:11:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb1056a43sm47060195e9.14.2026.12.19.06.11.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 06:11:35 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 19 Dec 2026 14:11:34 +0000
To: Hansaem Wi <hansaemw@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: 12c104bae3f3f507b8e647566eb1535db4aa9f3c
X-Gerrit-Comment-Date: Sat, 19 Dec 2026 14:11:34 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <41e8c97b6ce8933a783df97e65a75cbc67be3b01-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xev9y-0000000072D-16Qr
Subject: [Openvpn-devel] [S] Change in openvpn[master]: Keep credential,
 key and config file contents out of stdio buffers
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
 openvpn-devel@lists.sourceforge.net, hansaemw@gmail.com, gert@greenie.muc.de
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============6564304223786127235=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6564304223786127235==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="gtae8O3oBZM="; charset=UTF-8

--gtae8O3oBZM=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering, Hansaem W=
i=2E

R=C4=83zvan Cojocaru has posted comments on this change by Hansaem Wi=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change=
 subject: Keep credential, key and config file contents out of stdio buffer=
s
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set=
 3: Code-Review+2


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2448?usp=3Demail
To unsubscribe, or for help writing mail filters, v=
isit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageTyp=
e: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: =
I69b33fb29ea91fa010430de3ae357608fc780ac1
Gerrit-Change-Number: 2448
Gerrit=
-PatchSet: 3
Gerrit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewe=
r: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering =
<gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@ma=
ilbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2E=
net>
Gerrit-Attention: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Attention: =
Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert Doering <g=
ert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Sat, 19 Dec 2026 14:11:34 +000=
0
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--gtae8O3oBZM=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering, Hansaem Wi=2E </p>
<p>R=
=C4=83zvan Cojocaru has posted comments on this change by Hansaem Wi=2E</p>=
<p>Patch set 3:<span style=3D"border-radius: 3px; display: inline-block; ma=
rgin: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span>=
</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Dema=
il">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>=
To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?u=
sp=3Demail">change 2448</a>=2E To unsubscribe, or for help writing mail fil=
ters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail"=
>settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMes=
sage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/Vi=
ewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2448?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"=
/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </=
div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1 </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2448 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </di=
v>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@gree=
nie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=
=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Hansaem Wi=
 &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-At=
tention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2E=
de&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Sat, 19 Dec=
 2026 14:11:34 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments=
: No </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</b=
ody></html>
--gtae8O3oBZM=--


--===============6564304223786127235==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============6564304223786127235==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============6564304223786127235==--

