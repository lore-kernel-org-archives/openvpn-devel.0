Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421B7606A31F
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 13:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=V1mTEk3q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MsPvnaxU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=d+Uaru9u;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=UGQ2u7iL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YbH65nJ0a5X1hgSye92JN0Gnv0eEw1TCkN/YdHPDBIc=; b=V1mTEk3qs8dRdBypsCiDeLZQLe
	10xqnAF6s+2+aqFETzINLQm2XxCG8KM53dFwG/dORt1hminigiU0Eff62DXse5ZoMEiwFCynxguGB
	wSUs9nu42g2XFyCYiFw6Ut1UpCXzxAr49mLxgyU9NDYiY7d81/HupXvOOx2Lb54J7A8U=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xitmP-000000003vH-1Fgf;
	Wed, 30 Dec 2026 13:31:49 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xitmO-000000003v8-3H7u
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 13:31:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=igWwQyi2dXLBlbIWw83LA11w5+WcGmZrLdZ47oX7EXg=; b=MsPvnaxUI3a0ZspZCDW77XQY8U
 GsQ8/mHp7DPukeUg9NWq4nTAJZ52ikN3Cumwd4MMyx6U1FOMGEIvA5GAyOejyN38s0YWEvNzvljbr
 JZNFbGR64ZLoPBzza2uQIWAqG9gU1azpfN22bj1T1WKfrwT6FlRO006y9wrdjlc8XnLw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=igWwQyi2dXLBlbIWw83LA11w5+WcGmZrLdZ47oX7EXg=; b=d+Uaru9urL7ndauDtUcvdjEYtu
 lwEe8R5UtFX1wYWQjIy6DIv4o8SByOTjfx79pTTcWbZuBAU58h871y4let5ANmKrFIwQzwyvGKl7b
 kS18tgw5dpY4mCdiz9JMTLrnN4PFNkxuox38WHLRITe1syc/cgMAb/8nLjVK1fiN9F5I=;
Received: from mail-wr1-f53.google.com ([209.85.221.53])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xitmN-000000002qW-0lhH for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 13:31:48 +0000
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so3318803f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 05:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798637501; x=1799242301; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=igWwQyi2dXLBlbIWw83LA11w5+WcGmZrLdZ47oX7EXg=;
 b=UGQ2u7iLwWsTiHN0/IOPcRZjwqYvxG7TDP0iySDLOyUWt3TEwh7u57TbtwQUN/xvBt
 GcZwigstg7SxxVoe20Nv4NfsKE+NCmFmY1uLTnP25KgilMHEOy+Ef6vH8A8hlXsivG1f
 M1HWxdo5XxdFC+/XMY4bAWowIsErW2BeFlR4y5pbZvw65NnaIh81Q/zbuKGk0M3xyRew
 osdwTmhErbse5ksfHtRCceY+nESAVbxFwtlAwSXT6b0qq2kHS2HB8kP/zoc/V6BV5XUt
 HBV4IlOwUQV9s72E8IzyIiaZvKGxePL6aCsQmtRLLjKQ61fycd3yvt0JWwaMg2A4WKbK
 Xy+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798637501; x=1799242301;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=igWwQyi2dXLBlbIWw83LA11w5+WcGmZrLdZ47oX7EXg=;
 b=WZzrrcRe4Q158HKhRX7AWPxzveiqx0xkW7rR9yC2MMplCEtPV9C51/at1ey1tCqr1f
 qhqM79zlFKHlWyHt7dqeZDOhnGtBgMYEkVTuIhlPQyIIklG1QaloJNyDIGngHtWH3KtM
 FSZ/p0lSL6wdkhpiWcOyUwwIhcMiYCFMyzIl6wjFC9boeAwFWPQzgX/5R9U+2eCaBVlF
 wVliBBqcY/JnXpKuy0G862IZZD+qDHcy7hsYDd8UvBakGZ/JzTsJZ0f3KtfVf2UvnBi4
 T49rLn6pcDmkUh10AgUzBQEr6A9X5iwbqMHaqQepc5QveX+Dp9uH506AGn8xf2T0cEt2
 I76A==
X-Forwarded-Encrypted: i=1;
 AL+hErGSuaZIm+kn+8x1G/f7duuAZhu4T/21h8Emf8MWgRvod3EKux/+1Jnlb++jjb9iFsq0h93RvVhQ5IEzYl+1@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGXtQF3yVcKpoFoJWQiWlpwRKEdkesKidubLvrFmwbNXaYUaORE
 ngFW95cqFYDs2FdNnqZlpmTP/rVazCLD0YvmFEkxtTvulzok1BshTShqSoNeKSO04zFYptPyUdr
 FU+3zbGu47eP3tgNI4tnvWyNV+VSUFuFiZ0eG2hne9DM9K4xhvvDT0I6nYjiBnO1FPSBwiozflx
 kLhjlrfA==
X-Gm-Gg: AZFdTZcbMYdDKuXpX6yF1vo4dD+d5mRDL82mb+3p43IEhRFNFpi9eyoeTBEaJqgVBFr
 N+7l8xejd190y9PHsECy+BJW3vItJgb+U1anESjfF1qZm9BhVmoweOJKFUBkgReBYzn+OCPGcMy
 YHRkO41uBTeEAbcIlU0m00hnUr60jlY3sRKm/Er5TaN2Ui1/yLWaOYzSKeEYiTxZHxhmEjKxLFS
 /OUufwDO9oxmtJGCHpQkgP/521szFSW0ZniwseBzPSxUnaIKfxNREXKMqPqABKuo78z42E1wNDJ
 XbaFeO/X3z8irbsqBHOUccy+AcefOcwAei1yTlVAHwZix5J0cJjKFGg0RiOiFQwY6SaVpGDVE8a
 Ifp9+4TIK/RNNV9fFF+fG9vvEyJNj5G3+iOMztAAwWS87ptrpSbSS91vuvzgTHtJTVilXjflD3p
 GoFe8DXG58soTQBRyyPLP2/cPPEhP4cPgFHmxOWhrlzGGD8Czge/30xHYHXM0CrIYlED61l67po
 4VwCoaVA7rBsjwojE83OKiEjHRsJsANeEw0xy3xuqr4J5b5yL83KtPSy/e527lJPd6dl1iaKZwb
 CNeRIv5SCraSDVP5MkkQiQM9P1NFefqgtFxnZI9q1/ovAcx9hEQag06vflXQ76J/+JykBRns3OD
 avgAcNgE7X1ReGAjtDSmUGNccxxWOM/y6dM8n9OKnDMY7QkpnYUPfYd8D4fJ92iRNwqVMb2bTNs
 4UwEqwab3IYn3x3dVXR3eV8j5+Q2KDcDBt9Imd9A==
X-Received: by 2002:a05:600c:e543:b0:4bd:8bad:b53a with SMTP id
 5b1f17b1804b1-4bdcf85bd3amr307249235e9.2.1798637500380; 
 Wed, 30 Dec 2026 05:31:40 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101d0a1sm861794075e9.5.2026.12.30.05.31.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 05:31:40 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 13:31:38 +0000
To: Steffan Karger <steffan@karger.me>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168
X-Gerrit-Change-Number: 2511
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2511?usp=email>
X-Gerrit-Commit: 3b1090a9565f8d60d390d0c3cc20e62d01c19d93
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 13:31:38 +0000
In-Reply-To: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
References: <gerrit.1798630336000.Iaecddaa5e7a16e3058f77d8d9417c2caae468168@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjMwMzM2MDAwLklhZWNkZGFhNWU3YTE2ZTMwNThmNzdkOGQ5NDE3YzJjYWFlNDY4MTY4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <93ee77e7db1f5cc3e5e37f9e6bdeec3563134aed-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xitmN-000000002qW-0lhH
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tls-crypt-v2:
 default to force-cookie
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
 openvpn-devel@lists.sourceforge.net, steffan@karger.me
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2770255348369000975=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2770255348369000975==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="mdP5WL1zVjY="; charset=UTF-8

--mdP5WL1zVjY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Steffan Karger=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by Steffan Karger=2E ( =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail )

Change subje=
ct: tls-crypt-v2: default to force-cookie
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+1


-- 
To view, vis=
it https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail
To unsubscri=
be, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
G=
errit-Branch: master
Gerrit-Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae4=
68168
Gerrit-Change-Number: 2511
Gerrit-PatchSet: 2
Gerrit-Owner: Steffan K=
arger <steffan@karger=2Eme>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc=
2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
G=
errit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-At=
tention: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Wed, 30 Dec 2026 13:31:=
38 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--mdP5WL1zVjY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Steffan Karger=2E </p>
<p>R=C4=83zvan C=
ojocaru has posted comments on this change by Steffan Karger=2E</p><p>Patch=
 set 2:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 =
2px; padding: 4px;background-color: #d4ffd4;">Code-Review +1</span></p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Demail">View=
 Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2511?usp=3Dema=
il">change 2511</a>=2E To unsubscribe, or for help writing mail filters, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setting=
s</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><d=
iv itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction=
"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2511?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div>=
</div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<di=
v style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"disp=
lay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit=
-Change-Id: Iaecddaa5e7a16e3058f77d8d9417c2caae468168 </div>
<div style=3D"=
display:none"> Gerrit-Change-Number: 2511 </div>
<div style=3D"display:none=
"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Ste=
ffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvan=
c@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-=
devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Attention: Steffan Karger &lt;steffan@karger=2Eme&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arn=
e-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comm=
ent-Date: Wed, 30 Dec 2026 13:31:38 +0000 </div>
<div style=3D"display:none=
"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-La=
bels: Yes </div>

</body></html>
--mdP5WL1zVjY=--


--===============2770255348369000975==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2770255348369000975==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2770255348369000975==--

