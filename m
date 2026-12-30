Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DED606A68A
	for <openvpn-devel@archiver.kernel.org>; Wed, 30 Dec 2026 13:14:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OUYKGvZN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dtdEP5wo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NL5zBb4/;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=MS6Q/lub
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IrBalxq1Q1kRR4NPQuahhgW47/7Z1P0/X5AWMi4Hnd0=; b=OUYKGvZNYSbTcfIFxAmLr1V7bg
	N8ad14+rjfc8Eu0Dx5c5BstktvvmqScwQfsZOqj1sQc0rZIaNY97VrIlO9cQ1om/GKfFTQIyZPiAJ
	d0MEoQW26o8BWElPcznJX56ap0idHwyo05Ut5NI0iUxHFBFwKA7MKEo5jcWvGFR+ALQ8=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xitVm-000000000PI-0IEm;
	Wed, 30 Dec 2026 13:14:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xitVl-000000000PC-0nPq
 for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 13:14:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IBHflXFrGNosTPFKZ6iDpOxbIdQFdncSh+esvEA0Nig=; b=dtdEP5woZ1SYNuQ9hMdcBbSgWO
 3wZi4m4K61GFP8rI4IzR7D0/L0DNrAh0lmTRbVFaeUEZINn7eHZ1YAhzLMHsOJigCMbp6mkAZALmB
 It3e3CLa6urDuOrb2HwXWpaltvVKmkofJcoGws76csDsJYeve1zb3JqnZpyFkjJbrM+Y=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=IBHflXFrGNosTPFKZ6iDpOxbIdQFdncSh+esvEA0Nig=; b=NL5zBb4/YQMAtMXb9qcqQF70SJ
 2+AMTov28rxXwQLiLLnDVAogxf3Q46qooJflvZFLj5oNy5oU+T8XG4v3E+vGrVCWE7o+Kx4ndX6gx
 V+VhmdfWw/2Wovx/3ncW5YgXjQGRXMu+RlPr/hFYtJX3fS64VKJLylq9OXIiq4cKEhI0=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xitVi-000000000xH-1iDw for openvpn-devel@lists.sourceforge.net;
 Wed, 30 Dec 2026 13:14:37 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so51437195e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 30 Dec 2026 05:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798636468; x=1799241268; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=IBHflXFrGNosTPFKZ6iDpOxbIdQFdncSh+esvEA0Nig=;
 b=MS6Q/lub1i98uhKJeAKa02+miMyKdq6ON3a7ml19rKXTV2XpD6awq+xiHmE6RM/0pW
 35oNTBlK8mqNoe70NRPg3qaSZ6q2oStlry22Sj2+evC6KIZQEd5uKI86PXlVIZ9fyTo5
 yen2T9sIjj12wdi4rvkyTPv2tQNsr9SsCVh7W264M3I5EtK+byq56ME7t7Tyl+yaTTF1
 MarTMX2dRA5BsFARlMdgUxCGKXTBZmGUCv2ALSD0Jtzjoa3kpGamc/qyhVxk5GQDUylp
 ewl0ZyVUC+syayQ85LMIW4IM8POFjrx1Li28Z28LxGuPZXoHLxFiPY24nDVW9sD4GoOM
 7b5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798636468; x=1799241268;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=IBHflXFrGNosTPFKZ6iDpOxbIdQFdncSh+esvEA0Nig=;
 b=qy0FLHD+H6gdwZPzByj182+pbvuisz7ZqpAaPDXz+Jaj0mjrPR7/3wppjBq9I8Yrle
 wQR69lvgmKxcnjIuhX6PYc6TuQNqVdhzBZJKPHVsabZkHf8GvQsu475RmRgqowlLPkEm
 s+sRUMK/83RlvaHPpU61HmfXrzqxvYxOFhMeOOFpxEFcU2Sgm1418W4OMVAT7hJlZNoJ
 z46uBzWQiSOK8X53ZX8OJ/YKqRRWKQZF3kTRB/dVwmlGoaPEgiV69sJnPMpQsVKgFirT
 0iU2vyaV9B27VzCrxNClMtpjlcDIdyIA1vvKhh0NsXVN9gerHeCAlsb668dQu6RtG4M3
 rFrA==
X-Forwarded-Encrypted: i=1;
 AL+hErEPPbKj2l3kEdR/SCl9JY0dWBLr93RjgwGvfv61AXNw4WNMnWgY36g14rXaTbH035Kv1vQ7ZQlSPh1LE8+m@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHAf0P9aQbBWkQ+f1niTorZX42yoA9VQb5tMtQIYNbphgEkhe8W
 Pa7uxIvcVDzdVjz10W9PmPzoMtRZOkaTn/BZYEPWaXSh3jcwuc/rsZm6PmbPSRyxBlqfht+TKh8
 r8kAW88seI9i+FuyFYr4SjNG5KMHmjYtOdFPkRoorAUoDeq0Qc7uXdSpJ1TrtxKRMaGdo
X-Gm-Gg: AZFdTZfmItX60XZSejYIKPQDyDu8Ug3tIBEW9B/9eLs9ZjBgc/GVX1z9V7Et8yyzs7q
 f/j5LxEHcFYKcUc1nei1ysuYKAJ/eupssXfCvWiIOA2chW2wxjW9tbrbvMek+v6epD2HoMs8NVZ
 wKbQsR5CxaZAqFz6WjE/6GmplMTYT8bXxPiaUeFQgC/9UDs+gj+FLVXm2BU5ff6MOynLgAjeZec
 oWCZHdp5A6Q+SLSyqLIu+GhNs9aAR8vfqg3W9aWAkSJv1C0qOo7c/AXxWwxfyoC/XA+AlLN7cJW
 gDn1osic5Z2Li3smkweSzjvL1m2Qghkje5f4ZfgTpSh5DRVfFRIqGpGVGxeZTz6WFg2TwxKpx0s
 KkMHPZ56RADkNMGKDXCBSCXMexT9iw0IcEbpI/jEp0XQ98XJGfsJtPpFEBE/x/4XtxZkT6V0tdC
 Clsc3/I3g0cVathWtAuFyjgL/KzaSwYlAlKB4GO+ZfZx60JMNUnCwKhgm/1usEONxXdi3QUGa8P
 vwZRJDrjqVAOQFufTELTZ1Q8SSRV2+zOrVNmcI913utpNWmyYHULB9ql1L20YiRscqPG7Rh+jEc
 55OsPRnV/j1XUjU05KwJG9IAsGsAFRLCu1F7Uiu01/RE4e4lAjnXRNb4iAvINs+L+TQTo4z3ozy
 jEO6h7a3hGIN05OG+ghfVl15fhueD2udPJ5XwOPFcPGCj7GYANux9cP8v47sALl5Y91j5gOFYdz
 Tc4/dIJnSNZHxaLqxWuEOup7cPqKWdNW7glS9bcQ==
X-Received: by 2002:a05:600c:4e53:b0:4bd:8449:790b with SMTP id
 5b1f17b1804b1-4bdcf8be8c4mr409204945e9.5.1798636467754; 
 Wed, 30 Dec 2026 05:14:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e934bsm837987465e9.3.2026.12.30.05.14.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 05:14:27 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 30 Dec 2026 13:14:26 +0000
To: Steffan Karger <steffan@karger.me>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I011e4086ce4b187c69c85018c07c90712415957f
X-Gerrit-Change-Number: 2512
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2512?usp=email>
X-Gerrit-Commit: cc105928389721ea5ee84e1b05d054c4a63c5522
X-Gerrit-Comment-Date: Wed, 30 Dec 2026 13:14:26 +0000
In-Reply-To: <gerrit.1798630336000.I011e4086ce4b187c69c85018c07c90712415957f@gerrit.openvpn.net>
References: <gerrit.1798630336000.I011e4086ce4b187c69c85018c07c90712415957f@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjMwMzM2MDAwLkkwMTFlNDA4NmNlNGIxODdjNjljODUwMThjMDdjOTA3MTI0MTU5NTdmQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <307d6873ec8c4fe137b6aab0ba3e3f2d61a694ee-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xitVi-000000000xH-1iDw
Subject: [Openvpn-devel] [M] Change in openvpn[master]: tls-crypt-v2: check
 max age before replying to clients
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
Content-Type: multipart/mixed; boundary="===============7244719969111076653=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7244719969111076653==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="3wZUNoLcyLA="; charset=UTF-8

--3wZUNoLcyLA=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Steffan Karger=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by Steffan Karger=2E ( =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2512?usp=3Demail )

Change subje=
ct: tls-crypt-v2: check max age before replying to clients
=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+1
=


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2512?usp=3D=
email
To unsubscribe, or for help writing mail filters, visit https://gerri=
t=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-=
Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I011e4086ce4b187c6=
9c85018c07c90712415957f
Gerrit-Change-Number: 2512
Gerrit-PatchSet: 1
Gerri=
t-Owner: Steffan Karger <steffan@karger=2Eme>
Gerrit-Reviewer: Arne Schwabe=
 <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvan=
c@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforg=
e=2Enet>
Gerrit-Attention: Steffan Karger <steffan@karger=2Eme>
Gerrit-Atte=
ntion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment-Date: Wed, =
30 Dec 2026 13:14:26 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--3wZUNoLcyLA=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Steffan Karger=2E </p>
<p>R=C4=83zvan C=
ojocaru has posted comments on this change by Steffan Karger=2E</p><p>Patch=
 set 1:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 =
2px; padding: 4px;background-color: #d4ffd4;">Code-Review +1</span></p><p><=
a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2512?usp=3Demail">View=
 Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2512?usp=3Dema=
il">change 2512</a>=2E To unsubscribe, or for help writing mail filters, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setting=
s</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><d=
iv itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction=
"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2512?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div>=
</div>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<di=
v style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"disp=
lay:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit=
-Change-Id: I011e4086ce4b187c69c85018c07c90712415957f </div>
<div style=3D"=
display:none"> Gerrit-Change-Number: 2512 </div>
<div style=3D"display:none=
"> Gerrit-PatchSet: 1 </div>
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
ent-Date: Wed, 30 Dec 2026 13:14:26 +0000 </div>
<div style=3D"display:none=
"> Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-La=
bels: Yes </div>

</body></html>
--3wZUNoLcyLA=--


--===============7244719969111076653==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7244719969111076653==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7244719969111076653==--

