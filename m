Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22309606A331
	for <openvpn-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UXLn0tv1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bRu85BMB;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=bMGUeiYv;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=gv995L9B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HjGYlpnD8dE4Fc0f7SewSHI50sa9M6JiPT7JwD5mqME=; b=UXLn0tv1cS78kwzkR31eaXGzLb
	lZ7xOf+g/qEfIDwqv5WlLh6gAowaS3LTW9D0AfTxrM0XnijAUaPuof3ut1g0rJyl3PpnppBGMrcta
	Cjv0F1QVTFLfDGq+EfZ28LGCLmfnj6IdI6HcBFrh4jtR37iqqbB2c9HMD/lBvfQfTL4Y=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xdsI2-000000001Di-3QtT;
	Wed, 16 Dec 2026 16:55:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xdsI0-000000001Da-40At
 for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 16:55:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0gZY8xWXEuwo8DARiJSNBkgdwq5vGnAQ0qc/jWzdGlA=; b=bRu85BMBMrR2Fu8YIAMZDlQZNw
 rxnH7F7z8kVFrhhasEtG3RW8Arwvue/6Ki8ubpbLh5/hkna7Rz2McW2PGVzcIIW2TigU1xa+EHV/p
 XDh8u0xks/1661vC5VniSxMJJcS4AUdCowPgEgSUvNxdfavPj9oJ0e0b19bZP4ayx6c4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=0gZY8xWXEuwo8DARiJSNBkgdwq5vGnAQ0qc/jWzdGlA=; b=bMGUeiYvdp5Q/AP/X/IaAybOqZ
 LEBlIlalXM5GudNCsQDHWCGU6KB9U3HmIKjA5byVB9JuuYpYdNxB2xF1Cn9NpyKRaAR3fFR5uS4hj
 0nLp/FNusMD1y6G1S4tiih5qsdB/rIrpIhym8rAzNt8YL4PyqgMkLe2lxDUe03R90wqk=;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdsI0-0000000059t-1H6T for openvpn-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 16:55:40 +0000
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bc1bb3e785so11541915e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 08:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797440134; x=1798044934; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0gZY8xWXEuwo8DARiJSNBkgdwq5vGnAQ0qc/jWzdGlA=;
 b=gv995L9BHSMOFwR73WNG9zCP2tN5o298ixy6CJg0LtC8m4jmmqp9pTzpjytsDIqqMY
 RNWb91p4Jp+C0sXUfL7M8+nFROQChhH+PXwe8FqPj76iYS1dmS9+bg7IvIPThN9EgYOV
 MAlpnNxKzq65Su6i0pBvIkglpDqggkWJD8jftoxk7Z4Ia83ODdLca1ur8XkddqtgZTy5
 CKflzs4lgmxy+0KCENsRWe5wuThiGHEqylvd8ucCUY8euZ6GUYNLmcQQpGWvuppkYl3T
 t3Kc1jxTqp6jVcNfJtn0ZVLgRr0ksQ3nQvmGt3m4tiG1ceLYERlHiT/FNlpw94PE+FDC
 GCaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797440134; x=1798044934;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0gZY8xWXEuwo8DARiJSNBkgdwq5vGnAQ0qc/jWzdGlA=;
 b=mohMQ9d8//5nz++24SFaJTadNSJfI/COfnW8koAp77peht6b+JzrkoPu+RtlkTKKNL
 SNh7bQGvOyhvnvP3ic5H5ejLfxeoMhzjDF6/VtaYGC+f7SKnwosEx4moEahlUlWScT5G
 dHKCwxYTL733BvwIZLOlkDLneosUjEuIocprkfCvLWu0+pgaf1G2uHA6VG04PcjxjwKK
 42T+kplvLso8PKvWTjJqhdUXiBj59F2La4/wPi5+2IlOeubuWVw8p3eVU1nS8MODG+zY
 t3eTYjp9iqTDrpRLki8qFWqfP/6v9upkLJ6hfMuGmZKB/DkC6uUGZT8gEC9/TCk8iXRl
 2KJw==
X-Forwarded-Encrypted: i=1;
 AL+hErFNZrzW5uW9/gYzvw7/Bzql+WcW3ZxIckBmU0p7K2DTNyf9n3xmWzmyu/5APZkpEG52xQELr2hWAGFsLYct@lists.sourceforge.net
X-Gm-Message-State: AB4q+uG6Y8QAvZ0RYLho1i9fvqvMDXedlS9NOpldVXo0IOjtY/4ddz4Z
 QhgQ7ICdywEslcV3Zwuzu/SgdU4RSlMix3QjeHsp8n/obK4essM3wMBJJ6vh9mCA+k2nSXNY+QJ
 jJeYmsMIuG3sCP9smIRy23RdXrQe9r/hB2CQyA2L1vTocOD18KQkygqlshxwOjBA84WbH
X-Gm-Gg: AZFdTZe0M84ANZWUu3WhZ/FyhbQ5Y1gdKN/quhUt9J+4Fv0yWfCd7vkExOH44J0+7fO
 1WxshsmUd/7xIdNlQk/OjXG2XX0VDIg41UVet2XWg6KjgZlzaLY+Y9MVoXYEs3VvDocac3tOXWa
 PwDqb9mtBpNUUjbu3x+RhRO2YmtwHQNE/9SytcMsyl0pq9fS8lnRBXhQOGRO4H4wh4mDE19VTLf
 zfst8S8ltJknnHBhZsA+3AB9+TR/etC1QtJRUBDxc428V0ZG6fLxZZVCc7NfXIFrVvZLPPlIp0n
 9W3djrCatGRkrFfn6t0K7ikj47Ll1qCTZ3/LV1NDAysPSl3jtJ38sEtkZk6Gs+HB46bTLO+bKnd
 hlC22AM3a1haj+c05vx0OX88jXYPCEGkATPHZtHkJK2GxmhT0Vi8MmG6J1B1akA1eeuEg8SlwBt
 OBNsuEi9xIIs07dZUqrJ268neLsRpHD+jccVhv8UECmUgBujKarg2A2uPnyKFLeeG/GcNbsidUx
 Y0s/79JA4j+3JSHuIIC80fwr0GSP0ljiShP74kIU4YgkKc2gTzOxsaDIi/INh8u3jMQY/WTkm2y
 Fe53j5EZdvRSdA7uRoxtRT94tUq9mkO2WBEdjQ2QaW8qrBr9F1SXr9cPDkjCmGTyQTxpj4Ba8x1
 tSbeHI1S9jAoLF10jKwE/EKlEaJA9h8yrUR6HUd0l0Nu5E7DfUAHS/glisIAhM14mt46XugY58k
 YqLTTSXn4wc+OvlbYpJsOQPNvzFpxYwyRwioRo9A==
X-Received: by 2002:a05:600c:3f18:b0:4bd:85b1:4e9b with SMTP id
 5b1f17b1804b1-4bd92e51c58mr58476465e9.21.1797440133571; 
 Wed, 16 Dec 2026 08:55:33 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8977c55dsm159525245e9.3.2026.12.16.08.55.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:55:33 -0800 (PST)
X-Google-Original-From: "Lev Stipakov (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Wed, 16 Dec 2026 16:55:32 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: abandon
X-Gerrit-PatchSet: 30
X-Gerrit-Change-Id: I5cc100dd7dc810d7d1e6f29bb57584905fbcf4a0
X-Gerrit-Change-Number: 1759
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1759?usp=email>
X-Gerrit-Commit: 4a041946995e31a05a032252c452505f254008f6
In-Reply-To: <gerrit.1782820043000.I5cc100dd7dc810d7d1e6f29bb57584905fbcf4a0@gerrit.openvpn.net>
References: <gerrit.1782820043000.I5cc100dd7dc810d7d1e6f29bb57584905fbcf4a0@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyODIwMDQzMDAwLkk1Y2MxMDBkZDdkYzgxMGQ3ZDFlNmYyOWJiNTc1ODQ5MDVmYmNmNGEwQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <6f3d46e42a995f5703fadd05bd61e08a191442ce-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xdsI0-0000000059t-1H6T
Subject: [Openvpn-devel] [M] Change in openvpn[master]: oob: Send
 tls-crypt-v2 probe requests from the client
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Lev Stipakov \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: lstipakov@gmail.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com
Cc: "Lev Stipakov \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4714071465670602912=="
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4714071465670602912==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="8JwZJrMU8VY="; charset=UTF-8

--8JwZJrMU8VY=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Lev Stipakov has abandoned this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1759?usp=3Demail )

Change subject: oob: Send tls-crypt-v2 prob=
e requests from the client
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E


Abandoned

Folded into https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/1750 (PS31): the client sends tls-crypt-v2 probes as P_CONTROL_WKC_V2=
 with the WKc appended=2E
-- 
To view, visit https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/1759?usp=3Demail
To unsubscribe, or for help writing mail filt=
ers, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mess=
ageType: abandon
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chang=
e-Id: I5cc100dd7dc810d7d1e6f29bb57584905fbcf4a0
Gerrit-Change-Number: 1759
=
Gerrit-PatchSet: 30
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Gerr=
it-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ral=
f Lici <ralf@mandelbit=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=
=2Esourceforge=2Enet>

--8JwZJrMU8VY=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Lev Stipakov <str=
ong>abandoned</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/1759?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap">Abandoned

Folded into https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/1750 (PS31): the client sends tls-crypt-v2 probes as P_CONTROL_=
WKC_V2 with the WKc appended=2E</div><p>To view, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/c/openvpn/+/1759?usp=3Demail">change 1759</a>=2E To u=
nsubscribe, or for help writing mail filters, visit <a href=3D"https://gerr=
it=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope =
itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"ac=
tion" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1759?usp=3Demail"/><meta i=
temprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"displ=
ay:none"> Gerrit-MessageType: abandon </div>
<div style=3D"display:none"> G=
errit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: m=
aster </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5cc100dd7dc810=
d7d1e6f29bb57584905fbcf4a0 </div>
<div style=3D"display:none"> Gerrit-Chang=
e-Number: 1759 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 30 </di=
v>
<div style=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gm=
ail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Sch=
wabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none">=
 Gerrit-Reviewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>

</body></html>
--8JwZJrMU8VY=--


--===============4714071465670602912==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4714071465670602912==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4714071465670602912==--

