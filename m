Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B22606A31F
	for <openvpn-devel@archiver.kernel.org>; Thu, 31 Dec 2026 11:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=N7W27WU2;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SMbwTA5q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=KYXMoA3l;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=EIM+BD08
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VfITvfwmvFm0KUwuWxARoopupA/WBar/xqUAI1fHY+U=; b=N7W27WU22ZPKovKrT8fvTLWTvv
	0kFKa6uVrV/kPX79RKHYrshVO6YUV8Zz335NbGuiR/a/v6itUKnpuKL+n+cC+IYPp/TYsGuFTZnnn
	/ZHjTpPjyfdVOL4uJAhB/Evx1aH+HEAnjQRr5qhxVpX9OzakfpZUwALQX369F9sIhm+I=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xjEWF-000000005xa-1hTD;
	Thu, 31 Dec 2026 11:40:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xjEWD-000000005xT-3iyH
 for openvpn-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 11:40:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6Kn9DIqxGDl7HcmF2yNyioWcvW1302e/IGNijDPRM/c=; b=SMbwTA5qpWA89JCbGd4zn/PUI7
 KisUZ1p0PfFbsXroJYL+pR2E7qvi/6zNfVSpa6ZAeQ38SJIgJvarws5v73MI+cAkGefDoT5Vz8k0d
 qCv8pCaImNeUp21X8eRYX2EC6zUSfTbeIPYA4n9NC8NQBAncvkxjG2GevYgLJyTIn7VI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=6Kn9DIqxGDl7HcmF2yNyioWcvW1302e/IGNijDPRM/c=; b=KYXMoA3l4DJfJxIMVDxTEpZbcG
 ROmXjJVme0GQbgJrlW0HH3RWTnP6j3OzDq0fh7TuqJMk6qJ6lBBRQIHiYVXqnNYstbrD3IvN0AhJA
 LOd0i7cGZsgThRLh7JzdNcx4F4LxX84DoTalvZrnpRQe7EgIbk5gnW2dscCZX1SAeU1g=;
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjEWC-000000002bB-1ERB for openvpn-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 11:40:29 +0000
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4f13c94e364so3609533f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 31 Dec 2026 03:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798717222; x=1799322022; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6Kn9DIqxGDl7HcmF2yNyioWcvW1302e/IGNijDPRM/c=;
 b=EIM+BD08KgI2JXTsRKKiD8mjAdRNf1NgtpT+YVZrS2wB7Obz6ElJxtE301ys3Cz0BW
 O0Mph467UPtIJ8Ii7C9Yvt/0lXQMnMBW06PAJSFiP8JDS5NuDzcmO4swFOi0s98Ke6FA
 f5lSLp7nRB4Ebd3iASQutUVn0BbIxTYRuEqIB3DevHJtN8O+NmEusODBP5dNPDBBhZWT
 2RlDgZ6HoJPEGL3wSyd84izCer9R7zvgvZ7FKlVI73tRYvYMXM8YWbQzgQsFwtGnWGIf
 4N4jxNPvU4t/GM9TDT6OZxyWslOMyh6XJHVnWUuOc0+FbcEuUIaGET+NlqJSs3HPASYc
 ZlDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798717222; x=1799322022;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=6Kn9DIqxGDl7HcmF2yNyioWcvW1302e/IGNijDPRM/c=;
 b=1BV9WNED48MzwKwy9P1DuUu4V9lgNXtaMoMSfS9yIjwb4AkthJmwAlRFhc0mhFZxCW
 uJ7cpauUdlsoKk8mBQ33TBZdstNLYsQHfBZmI8ZetpDGqyqA0ulh6diN2r1WLeGKmKuH
 ml5vLZXCzIk4mcqAuDiSxpxzhpe8wEhj2tZXQa6fhE6wpdoL19c+PV1Umw/K9VF+/dpW
 A5tKiHx8jdPOrUo9NzwL4mNemhbAvxyWwj3qqC0W/sNmBNii2OkQvsm2T9q98giXrpti
 NQZNB0f0NK2kQj1+DzgqU+kpivYR8hH/Zn9/Qc4s4jbrvatunp624U0MSKCg3C3HEtbz
 z/NQ==
X-Gm-Message-State: AB4q+uFE9nvv3Zl2Wj8Wtgy8H8Pmm/NNVEsirSigtfjJ1i98cwuos74b
 KAoHhsnGQvGN3YuNYIx6Iw1jMyu8m4ygvtFLa3ZO6h6CZkBYiPjsBaBWeVwshwQr/HcLlz+y36z
 nYO7LJlOSm451pehzlRIM2N5DVtkd6hMr1HuMiwHnyrCOwCvTAIESZwm+HcsZV2WH3HVry74mtx
 osqT9DGA==
X-Gm-Gg: AZFdTZc46hrRzqx96c4noWBclNv+iXSzJ2BW9EUBAOhnFny0ZcEF5hOwAC2uxsWLsfl
 02FeXQ5A4Q+FDFeT9ql8umHKv06t+eYyrTtJHzmj52CBNXSQacvwX4AXml6g28OrV0rwgJdFF6o
 WiExeSa152Tn/rDhukX6Hkz9EmngegKupUcdSQRgj7CLx6JRXQMyuy7Mb08oIsDqyzo447k9eNx
 JLbiZkPVSBbUubbGWRFzXu3mufGTgSbSJS6sEg2cJBLn7aOk2gpjaNTNk7Idbs0FI6/nt14QP4N
 0WcY4tnf4uQaNulmvhr36Zp1N0CRuZ+6Axs61aNh9Qc17ct1iwHmbslV9IljW3oN8PQInKcyVNr
 YJxZsfmp+4znGpIRC1n8tVbo7J3z6nwXeIXlXD5enmcZqyKxXRyK/+6FS5su2VEv7d/rP/z/IWY
 x7QqUKWpywAsF6sINEue7BtamQ4Hxdv7L10EIrZQIoAB0OGevp9mr8mucobtK3BcLpkRr/SquvH
 iJKssBPCJnEtOGm41Nule0rBoYTKeAnDJhRV9by3yHRnG92j5961YvkwIr0N5GmGeYlVrl79aql
 7UshRDKO7AtAkn6SF4CB2L9h05kGtnd7b3vS47jxOPtQPypEZbj8GosJ0Nqto+ImFyXQk97/flS
 L4En2RKy2x4LfYfP909bu0vl8IooPOD3+OfonnFKuglNa5pWI2mBpQQ4pS/OOwELrNyap65b7j9
 pQf5+xZOdODAkYSBsJdyw8Y2cNZVF/0zSmENoMoA==
X-Received: by 2002:a05:6000:4387:b0:4f1:6d7c:749b with SMTP id
 ffacd0b85a97d-4f16d7c80f4mr17513193f8f.30.1798717221468; 
 Thu, 31 Dec 2026 03:40:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f15dfa20e7sm36177898f8f.4.2026.12.31.03.40.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 03:40:21 -0800 (PST)
X-Google-Original-From: "Arne Schwabe (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 31 Dec 2026 11:40:20 +0000
To: Ralf Lici <ralf@mandelbit.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I5c229bcce9e40ee0cabbd39cacf21865cc6a6087
X-Gerrit-Change-Number: 2514
X-Gerrit-Project: openvpn-rfc
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn-rfc/+/2514?usp=email>
X-Gerrit-Commit: a6ad7ad8a08194dd17c3350da2c572b045f5b5a2
X-Gerrit-Comment-Date: Thu, 31 Dec 2026 11:40:20 +0000
In-Reply-To: <gerrit.1798653934000.I5c229bcce9e40ee0cabbd39cacf21865cc6a6087@gerrit.openvpn.net>
References: <gerrit.1798653934000.I5c229bcce9e40ee0cabbd39cacf21865cc6a6087@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4NjUzOTM0MDAwLkk1YzIyOWJjY2U5ZTQwZWUwY2FiYmQzOWNhY2YyMTg2NWNjNmE2MDg3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <9425acbaa09f8eb6f4e18dde908ad43fd9e3c93a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjEWC-000000002bB-1ERB
Subject: [Openvpn-devel] [S] Change in openvpn-rfc[master]: epoch:
 strengthen recommendation to follow remote sending epoch
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Arne Schwabe \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: arne-openvpn@rfc2549.org, openvpn-devel@lists.sourceforge.net,
 ralf@mandelbit.com
Cc: "Arne Schwabe \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5082978950303611766=="
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5082978950303611766==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="yKtcyXN/Bv4="; charset=UTF-8

--yKtcyXN/Bv4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Ralf Lici=2E

Arne Schwabe has posted=
 comments on this change by Ralf Lici=2E ( https://gerrit=2Eopenvpn=2Enet/c=
/openvpn-rfc/+/2514?usp=3Demail )

Change subject: epoch: strengthen recomm=
endation to follow remote sending epoch
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1: Code-Review+2


-- 
To view, vis=
it https://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2514?usp=3Demail
To unsub=
scribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2E=
net/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openv=
pn-rfc
Gerrit-Branch: master
Gerrit-Change-Id: I5c229bcce9e40ee0cabbd39cacf=
21865cc6a6087
Gerrit-Change-Number: 2514
Gerrit-PatchSet: 1
Gerrit-Owner: R=
alf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn=
@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=
=2Enet>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Comment-D=
ate: Thu, 31 Dec 2026 11:40:20 +0000
Gerrit-HasComments: No
Gerrit-Has-Labe=
ls: Yes

--yKtcyXN/Bv4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Ralf Lici=2E </p>
<p>Arne Schwabe has posted comments=
 on this change by Ralf Lici=2E</p><p>Patch set 1:<span style=3D"border-rad=
ius: 3px; display: inline-block; margin: 0 2px; padding: 4px;background-col=
or: #d4ffd4;">Code-Review +2</span></p><p><a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn-rfc/+/2514?usp=3Demail">View Change</a></p><ul style=3D"=
list-style: none; padding: 0;"></ul><p>To view, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2514?usp=3Demail">change 2514</a>=2E T=
o unsubscribe, or for help writing mail filters, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsco=
pe itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D=
"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url"=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn-rfc/+/2514?usp=3Demail"/>=
<meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: comment </div>
<div style=3D"display=
:none"> Gerrit-Project: openvpn-rfc </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I5=
c229bcce9e40ee0cabbd39cacf21865cc6a6087 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2514 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 1 </div>
<div style=3D"display:none"> Gerrit-Owner: Ralf Lici &lt;ral=
f@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: =
Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2En=
et&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Ralf Lici &lt;=
ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment=
-Date: Thu, 31 Dec 2026 11:40:20 +0000 </div>
<div style=3D"display:none"> =
Gerrit-HasComments: No </div>
<div style=3D"display:none"> Gerrit-Has-Label=
s: Yes </div>

</body></html>
--yKtcyXN/Bv4=--


--===============5082978950303611766==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5082978950303611766==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5082978950303611766==--

