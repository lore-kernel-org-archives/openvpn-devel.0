Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1653F606A31A
	for <openvpn-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=MIeun0fm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OMiegyw4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=W/sNu1wU;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Be0kXkpg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TDwfpJmrGsvQJDwRXDL9WEg+5CLDtZ6CtD8t14/31BE=; b=MIeun0fms7mPPYI76vlsl8hc3h
	VhQAmY3Dg65Q0mKejADt71KNVho0BOgfDDbHf4kXCJwkkpYmUTnmnEztiMxI2LRXSQK9QPrQ7YAHN
	oeM6dDAyOK2TgRDJcWjk0HvqjkMqzOvE+5lJD5Qez+8TgOEyNHIRSNgXDhsX1geuKflY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYifS-000000002fr-3Hih;
	Wed, 02 Dec 2026 11:38:34 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYifR-000000002fk-34EH
 for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:38:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uvodAKrqskcPUQjfH8bzdUr2trN+sYMg/aDuAeszsx0=; b=OMiegyw4FUBMkqe5YwHg6p9OCZ
 i7nAOiY9uZe8GxGmZasKSRjHddoNgl2T34/Wx2GpbXjmPNYD/TEUArTiGIRwJ7Tme3uJbgr69uV2F
 aOA3sduZM6CBcKLARbdBpw0c9TtsBA5oy7p4fMxk+3KnNy6kp6dpyWqusd5G1iMJuIuw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=uvodAKrqskcPUQjfH8bzdUr2trN+sYMg/aDuAeszsx0=; b=W/sNu1wU5VEQ/V3PTc0oYsuElA
 l+oxmP711iVGn/83v+Akj+3Qo4y/IUXkul8REDRLjb04eVVf99L2PUPqLlE4D1fkRCcvFi1VLzDgE
 tvgiWX5K88HQpGG0V5BitqjA39SfU+pzW8A9yzXU11B+d/02PU/+TVeqYS2eevZxZUPI=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYifR-000000008PT-03Kh for openvpn-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 11:38:33 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so19592395e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 03:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796211506; x=1796816306; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uvodAKrqskcPUQjfH8bzdUr2trN+sYMg/aDuAeszsx0=;
 b=Be0kXkpgE3LWzBI6F6hYI/4/YGy7GQN3VpokkuSmYSDp3va2feJRpMVRTHxXZtwvpq
 MTKfItkHuy1RRmB2QvFzr4uaOlHk72gk+8zZwegyohOfnhInfYgBgXXMEdbhQ28uR33E
 hiTV5CQR2l4gVpQMcffRa+twClUyFbIFdQYtPkQa2V4LJgW8lE9/X3UEkWDb5fsA94c1
 BujQVvZrkJtIpUeUSueSKadA/l+cfw7xtTw4Mywnr4xMp60JrAIcgh9KYTnaZCWAqK7Y
 B8XKVPcEyz84nvVKEzNnjrZ0S6/hLshj22/5dFFH0qId0htsmgyxig4FBT2rUyKA9oQ8
 51Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796211506; x=1796816306;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=uvodAKrqskcPUQjfH8bzdUr2trN+sYMg/aDuAeszsx0=;
 b=Oq99kuNIDGs7UKa/UYBiyA/4XERjbdUzzVMYhasb7yPBSnxqCXHywecUbUO4Jl3ywP
 g76QOLdKDxVHjBhf+pmXr1WkTtitdZbkr9sFH/7ulI0KYtBbDMo/tIUy4aZhb9+rA8Uw
 I93VG1Rswj43w96odAz9ARCGIstbm+3sTbwWiIH1W33gtEUhLFcFYyHVDWmCFgZ5QYuZ
 GDfpAYHLlqbDJ3vvZErsMVMe9rsChcd4arx6rGwz7JiewpttKlEPgQeDNTJJ8es10Kwf
 G0FcUR9hNeKJvT8anJhhst1GhJjWyoPfk61Dl+ZbkXys9MwW7NjiYpW3LO3z2QcRrQbt
 HOrg==
X-Forwarded-Encrypted: i=1;
 AL+hErHsQU9X9cKppQTruHvbozrdXZnYWCb2mBGr3/S0nrZP6VAbKuB658e8NI3St197tqT/259u63Xicj9uNBzQ@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8XQXEEp4xSOrbD4vXiadr4M19E0+ByVQt1BUSCEO1FqVr7fiqW
 y+WCVPTD6+ZjzHj8/D9iEx6sbpKBR061wDDbFhUcZlf3TwFXXmF91dWvoTL19fC4r6pRI/ZlPXO
 f3ySDfn2mleEUSjF1NjjKMVR2n2UuKiryKA7JEDrWYXZBMKddOoc86xuQH0RIH0r8VZuh
X-Gm-Gg: AZFdTZfDmEjG/ossmwQbkQe88TGjl2vHIWm6Hpk/TKyDmHOrc0uAEsRMBc0ht1mskQh
 7uCjM+wfWt5r2QHhDkykanSU8aaonY8mmXxElBN8iV26Lh57qs6YqqtHMHbwLtYYhKxj11vD4vB
 gf56QBXhqiuStBBYLiQne1ZG8RhBdqsal01sCRm4fRnFBnheup6Bqi4/MiVpCu/aopMChkF/ZiF
 wK8EZ9xjPoMV+V1OA9NuwpscphL0VBi+LIamfmfByzZDPyBk3ho9Juy5brhrUWLqSye/0800gGl
 SKGIUhyILwLHZWH6YEoanhbPsghy1H2R723/i2K8AltuwxIEqY7g01UnMK35bfk6BNPHWkiqDRt
 TtBCs8pfk4ZasGSdBdKcuZ7C6esW2/B0kmuDKCEPTRzLZL6Zx4FoNStn9ipfW/cCUiuG4vAIsVL
 dl1BZFCzlsr+0PWcYFaE06armFvcaqx/sUzEiUaHNXtOCjYaSn1dGXS4J70lt1mUJNm/yO3hfVP
 pv+u/BtF9td/tKul0a9BG1VYV5Gj/zQRoUZFkqsFwIwcK5OP7JtDvR4gV2goLct+9SeoJG7GkCT
 wEAFzToCZwQIrz1t4cf3hYsQdb57fEVpItwx5Xp2eKL0uaKF23K2Bs/2T8cHbwwtAaa8y7cox4n
 s+WKxv08GE0fUhBS+HxCqcRG5dSpPU/bm3PpccYeYhlGzLNu7xtu966/xIw2J1WYVCT1AhxsukN
 kA73y63pSxbxMKsw==
X-Received: by 2002:a05:600c:47d6:b0:4bb:aa6b:b7fc with SMTP id
 5b1f17b1804b1-4bbaa6bb854mr294147895e9.15.1796211506279; 
 Wed, 02 Dec 2026 03:38:26 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67fe75sm88199241f8f.24.2026.12.02.03.38.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 03:38:25 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 2 Dec 2026 11:38:24 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 12
X-Gerrit-Change-Id: Ia1e7db95615d99ef9687de7c4e996dc8033e2631
X-Gerrit-Change-Number: 1783
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1783?usp=email>
X-Gerrit-Commit: e94e2da2f9045c18e28b128707d12d8a8df6f619
X-Gerrit-Comment-Date: Wed, 2 Dec 2026 11:38:24 +0000
In-Reply-To: <gerrit.1784067448000.Ia1e7db95615d99ef9687de7c4e996dc8033e2631@gerrit.openvpn.net>
References: <gerrit.1784067448000.Ia1e7db95615d99ef9687de7c4e996dc8033e2631@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzg0MDY3NDQ4MDAwLklhMWU3ZGI5NTYxNWQ5OWVmOTY4N2RlN2M0ZTk5NmRjODAzM2UyNjMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <032d3f5b088fa020c95777a13957174fcf77ee8e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xYifR-000000008PT-03Kh
Subject: [Openvpn-devel] [L] Change in openvpn[master]: multi: assign
 clients from a named subnet-pool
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 antonio@mandelbit.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0476846925189009506=="
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0476846925189009506==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="6rTRYR6aeAI="; charset=UTF-8

--6rTRYR6aeAI=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

G=
ert Doering has posted comments on this change by Antonio Quartulli=2E ( ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1783?usp=3Demail )

Change subject=
: multi: assign clients from a named subnet-pool
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 12: -Code-Review


-- 
To =
view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1783?usp=3Demail
To =
unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: =
openvpn
Gerrit-Branch: master
Gerrit-Change-Id: Ia1e7db95615d99ef9687de7c4e=
996dc8033e2631
Gerrit-Change-Number: 1783
Gerrit-PatchSet: 12
Gerrit-Owner:=
 Antonio Quartulli <antonio@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe =
<arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lich=
tenheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerr=
it-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atten=
tion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lic=
htenheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Wed, 02 Dec 2026 11=
:38:24 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: Yes

--6rTRYR6aeAI=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Gert Doeri=
ng has posted comments on this change by Antonio Quartulli=2E</p><p>Patch s=
et 12:<span style=3D"border-radius: 3px; display: inline-block; margin: 0 2=
px; padding: 4px;background-color: #ddd;">-Code-Review</span></p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1783?usp=3Demail">View Chang=
e</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To view, visit=
 <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1783?usp=3Demail">ch=
ange 1783</a>=2E To unsubscribe, or for help writing mail filters, visit <a=
 href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=
=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div it=
emscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><li=
nk itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1783=
?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div=
>

<div style=3D"display:none"> Gerrit-MessageType: comment </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: Ia1e7db95615d99ef9687de7c4e996dc8033e2631 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 1783 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 12 </div>
<div style=3D"display:none"> Gerrit-Owner: Antonio=
 Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@=
lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:n=
one"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&=
gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-A=
ttention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Comment-Date: Wed, 02 Dec 2026 11:38:24 +0000 <=
/div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=
=3D"display:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--6rTRYR6aeAI=--


--===============0476846925189009506==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0476846925189009506==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0476846925189009506==--

