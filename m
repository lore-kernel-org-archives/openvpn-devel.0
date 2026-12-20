Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28D54606A32F
	for <openvpn-devel@archiver.kernel.org>; Sun, 20 Dec 2026 01:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=D817ZO9g;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UePj1gYj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=VFMkEoQ2;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=PRVmjxUL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LQZI0xL5Bu35r3ibRcminXo6cBipWiUPeBnjFwbbA5Y=; b=D817ZO9gVAlxJdKNvngYg5ULht
	/1snhoWvkazP3G9w7dbYj8+4x05PGE94y/tLWC3xzlwixBMuz3gGljLuodDMml69o95Q8ekDZjiEG
	AKRy2H/s2dqZDhfn258pyqDipRhZu4betOASaH+XmQ9/MlC0TiyzkvYPGKM6tb7rguJg=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xf5vn-000000001Og-1jwY;
	Sun, 20 Dec 2026 01:41:47 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xf5vZ-000000001OQ-0kmt
 for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 01:41:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=B2gOiivCVjTd+9YaXSncSa1QV8WmdVIltQLwxHX3f/k=; b=UePj1gYjuyUsEFjvIZR3k2uINY
 5ziks4fgCT3b/96MIvPy5E7xvKlwqbeqRElndJ3ovI+FhTTI60Jf1/auUEl43aAap01uL9Vd3UDsy
 Q8CY/ph9niHb5D5F7KIU4aVNU/thcUVGCtOf+EZ4P8Rpz7R/qfMok7+zsXKa42NkLrhw=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=B2gOiivCVjTd+9YaXSncSa1QV8WmdVIltQLwxHX3f/k=; b=VFMkEoQ27Ezn2Pwy//4Xe2vI2p
 7iTnUMdGXD8bLyJqmUO1Nk/Z/5DgJelr36KK6JqcqKxtchOXdpT9lxNAunAdfFtkawaZ64hR1u6Vy
 3ybUb8m7HBpggpm1wb/WtQGxzE0exVIIljLvVAJAlm4AiJ5lw8UKjZC579ULlbU1OI4o=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xf5vU-0000000076A-0jkG for openvpn-devel@lists.sourceforge.net;
 Sun, 20 Dec 2026 01:41:29 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4ebf0a48c3aso1843469f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 19 Dec 2026 17:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797730881; x=1798335681; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=B2gOiivCVjTd+9YaXSncSa1QV8WmdVIltQLwxHX3f/k=;
 b=PRVmjxULt1f829hvwz/JY3/wwhOotpqnBG1dF1sip4rruixHFwN8625e8PqHIISSk8
 1lEAQ4TGXYsIuIVCt40NRV2VPjqH26oBHTg/Qmw6tiGv2et1tyJf5SeSGPnpfEjamoER
 9jPBs2SyL2tdlpCUXpNpUCaRt4OdRQ/pzHWUMcffYMooQB8zq/ea4cJV73jExgULTSmc
 +bSn2w8ust7vD3ACgmJu+8YDgWFc14U/ExutdNAEKiKYjmPxlgnRXcmImxNL6HNSm9fT
 n0mgYBHnCUHAkE0Nhu5Iw6Y9V38ELGKWfawe/HvU0/MtpGqdP3aZx6RZHjEss8AotlfC
 EGkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797730881; x=1798335681;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=B2gOiivCVjTd+9YaXSncSa1QV8WmdVIltQLwxHX3f/k=;
 b=CYyCrXdYjeOS1nGHAmSamUlRPblvnEBOUmTL6+kvLG6JfhHky/eJ+w429F+Wz/21uU
 PvixHj/XEIij3jC4o0iCsv45FgJCDbfuOxR5wNJq+eR2hRXZE+iHdPC/mx+Ea8ZzgEAU
 hv/Awk+1oc7CFvKOPw88BSkDb/EaIoOhXG0TTmAat2MOI5muQOLxVQ+QCytUPnwEej3B
 BPAF3Fi3O+wl5C6/49TmY2HA3bjUL63y2ofCAsKMwN07SKMI8YWeJej3b8cXnoz3NI70
 kc+vYnVrRbsb0amLXoTIDS8J1wW4aUL5z9fAixzYIgaqla5i9YetItSNtE2IPGolJpic
 rQzw==
X-Forwarded-Encrypted: i=1;
 AL+hErFOgoWHOfmkyBiA45VFdpYy1zk95iGMd6FCrv0Eyzo6ZNa66guk+8y7XA74LBTdrcdwvzd44B8xAomIuFsX@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGz7b7j9lVN7yVdCmVxUNs3kmpJRjpc/QDm8rxAa2qEe1MV4m3q
 TMVEWgFrzG3u62YWdj2OK9+3ckNSLqzCUSjuEJZFZ8nJSRQ6TTS2PbdCcxYyX9Q3lO8A1IsDejg
 03UbWE0Tz1G9n/iOITMztIHLSkjmlwuB5bAtDbccsXRtwXoNcMP3hp0cx80BqwBV58ccW
X-Gm-Gg: AZFdTZdDZGOJwH+oPa9s9UJm2pqY1bHVvR880wo6k2SGe9bz3aNLAMCyLdPmWGf407P
 3LXMoIEcroHRw5NiDHGqeXSkE9TF89NTMQOTg84addR033h39oQ2umX+6h1QP+ZFrXdvuEfxIYB
 UmSsbiQgcUY9qB1we/M8blldk2J51fAZI2YuCw40JhQFONNLxL558xht5cE3WYgm837l0awzs+X
 epO4ahNjWA4mLkfUy9yg4snlIzB+eAOgUZqomb1klwcrXiDo5MTNa5aAxjOPIgu2W442E9nVY/b
 y4lKwOE+1DG5ls5Z8lbYW1cJx9PI76lRWzytqKolwTWdOOau7vDjYgP8UyjAJKaA4+79sYdqS7E
 q8I9b+Oq2j4kNbk1VHQ5kNwcWpioHT5UkLuPoBC3QBARjqphVUl4fKwHPzHsPGRtgGIUdNGR8n8
 OZzthRqMs3SoPWnxQUqRtDzMedqSsB9JnajY41V3F9j2RDtpsXZR62Citm0LyzlNq9lEiwScMJQ
 DD1/Q4dnTppvjGS+fpRJ4zzZPcZWaVcw7cEwil+NrS9/XHD2yQFSp5kTvZQlao3fO5GOQsCVyGT
 9erMn6HZ+WmlgeJ/A2ULfO/z5HX4pDaH7i0zGaaitwxixyV0aXPRMM7k5bTorf1ikzN+DcPMKdv
 O1Qso/DPndgtScZPos/TNieXUu61UridDmL6IDKunLfpukzqwY9hLO2e+wE6uXpRHFTwALFYcf5
 UsevQ830xT8Y+ggdqVnWF9/nKE1N5I4gyl8tTfjtWgSaZWtgDDmB56Upr98+o=
X-Received: by 2002:a5d:5f50:0:b0:4ec:a50f:faf6 with SMTP id
 ffacd0b85a97d-4eef4221518mr5244528f8f.6.1797730881049; 
 Sat, 19 Dec 2026 17:41:21 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa439c8b8sm950802f8f.19.2026.12.19.17.41.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 17:41:20 -0800 (PST)
X-Google-Original-From: "Alejandro (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 20 Dec 2026 01:41:20 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 5
X-Gerrit-Change-Id: I379c36e1557178d22d3ee27cd6ed51b5c3a2e793
X-Gerrit-Change-Number: 2002
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2002?usp=email>
X-Gerrit-Commit: db98df96ec1d6e524ba00d0f496e2cbbc9b7ab69
X-Gerrit-Comment-Date: Sun, 20 Dec 2026 01:41:20 +0000
In-Reply-To: <gerrit.1792254068000.I379c36e1557178d22d3ee27cd6ed51b5c3a2e793@gerrit.openvpn.net>
References: <gerrit.1792254068000.I379c36e1557178d22d3ee27cd6ed51b5c3a2e793@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkyMjU0MDY4MDAwLkkzNzljMzZlMTU1NzE3OGQyMmQzZWUyN2NkNmVkNTFiNWMzYTJlNzkzQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <e9b45c45d1650dc9d695e5f17f052a6d4b918f6e-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.3 (+)
X-Headers-End: 1xf5vU-0000000076A-0jkG
Subject: [Openvpn-devel] [L] Change in openvpn[master]: Keep the outgoing
 control packet in a buffer owned by tls_multi
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Alejandro \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: alepacheco99@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com, steffan@karger.me,
 lstipakov@gmail.com, antonio@mandelbit.com, gert@greenie.muc.de
Cc: "Alejandro \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8408430778268049535=="
X-Spam-Status: No, score=-1.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HTML_MESSAGE,MAILING_LIST_MULTI,
	MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8408430778268049535==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="dYZlfBiNMMU="; charset=UTF-8

--dYZlfBiNMMU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Antonio Quartulli, Arne Schwabe, Fran=
k Lichtenheld, Gert Doering, Lev Stipakov, R=C4=83zvan Cojocaru, Steffan Ka=
rger=2E

Alejandro has posted comments on this change by Alejandro=2E ( htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002?usp=3Demail )

Change subject:=
 Keep the outgoing control packet in a buffer owned by tls_multi
=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 5:

(2 comm=
ents)

Applied both comment wording suggestions in PS5 (comment-only diff f=
rom PS4)=2E Thanks for the review!

File src/openvpn/ssl_common=2Eh:

PS5: =

Done


File src/openvpn/ssl_pkt=2Ec:

PS5: 
Done



-- 
To view, visit htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002?usp=3Demail
To unsubscribe, or=
 for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settin=
gs?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerrit-=
Branch: master
Gerrit-Change-Id: I379c36e1557178d22d3ee27cd6ed51b5c3a2e793
=
Gerrit-Change-Number: 2002
Gerrit-PatchSet: 5
Gerrit-Owner: Alejandro <alep=
acheco99@gmail=2Ecom>
Gerrit-Reviewer: Antonio Quartulli <antonio@mandelbit=
=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-R=
eviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Gert =
Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Lev Stipakov <lstipakov@=
gmail=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-Reviewer: Steffan Karger <steffan@karger=2Eme>
Gerrit-CC: openvpn-de=
vel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attention: Lev Stipako=
v <lstipakov@gmail=2Ecom>
Gerrit-Attention: Antonio Quartulli <antonio@mand=
elbit=2Ecom>
Gerrit-Attention: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>=

Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attenti=
on: Steffan Karger <steffan@karger=2Eme>
Gerrit-Attention: Gert Doering <ge=
rt@greenie=2Emuc=2Ede>
Gerrit-Attention: Frank Lichtenheld <frank@lichtenhe=
ld=2Ecom>
Gerrit-Comment-Date: Sun, 20 Dec 2026 01:41:20 +0000
Gerrit-HasCo=
mments: Yes
Gerrit-Has-Labels: No

--dYZlfBiNMMU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Antonio Quartulli, Arne Schwabe, Frank Lichtenheld, G=
ert Doering, Lev Stipakov, R=C4=83zvan Cojocaru, Steffan Karger=2E </p>
<p>=
Alejandro has posted comments on this change by Alejandro=2E</p><p class=3D=
"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Applied bo=
th comment wording suggestions in PS5 (comment-only diff from PS4)=2E Thank=
s for the review!</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn=
/+/2002?usp=3Demail">View Change</a></p><p>2 comments:</p><ul style=3D"list=
-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>File src=
/openvpn/ssl_common=2Eh:</p><ul style=3D"list-style: none; padding: 0;"><li=
 style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002/comment/4a6caa1=
d_e762a9d3?usp=3Demail">Patch Set #5:</a> </p><p class=3D"blocks" style=3D"=
white-space: pre-wrap; word-wrap: break-word;">Done</p></li></ul></li><li s=
tyle=3D"margin: 0; padding: 0;"><p>File src/openvpn/ssl_pkt=2Ec:</p><ul sty=
le=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0=
 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2002/comment/03cf154b_8850d3bc?usp=3Demail">Patch Set #=
5:</a> </p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: b=
reak-word;">Done</p></li></ul></li></ul><p>To view, visit <a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002?usp=3Demail">change 2002</a>=2E T=
o unsubscribe, or for help writing mail filters, visit <a href=3D"https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemsco=
pe itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D=
"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url"=
 href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2002?usp=3Demail"/><met=
a itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"di=
splay:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"=
> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch=
: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I379c36e1557=
178d22d3ee27cd6ed51b5c3a2e793 </div>
<div style=3D"display:none"> Gerrit-Ch=
ange-Number: 2002 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 5 </=
div>
<div style=3D"display:none"> Gerrit-Owner: Alejandro &lt;alepacheco99@=
gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Antoni=
o Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div=
>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank=
@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:=
none"> Gerrit-Reviewer: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<=
div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razva=
nc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: S=
teffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=3D"display:none=
"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Attention: Lev Stipakov &lt;lst=
ipakov@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Attention=
: Antonio Quartulli &lt;antonio@mandelbit=2Ecom&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Attention: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eo=
rg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &=
lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Attention: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2E=
de&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Frank Lichtenh=
eld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Ger=
rit-Comment-Date: Sun, 20 Dec 2026 01:41:20 +0000 </div>
<div style=3D"disp=
lay:none"> Gerrit-HasComments: Yes </div>
<div style=3D"display:none"> Gerr=
it-Has-Labels: No </div>

</body></html>
--dYZlfBiNMMU=--


--===============8408430778268049535==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8408430778268049535==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8408430778268049535==--

