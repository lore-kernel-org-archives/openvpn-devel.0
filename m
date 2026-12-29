Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452B6606A31F
	for <openvpn-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=E6Sq7YPs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=bzD+1XbX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TuCxseTP;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=YzUW8LSJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EoJwxKVHdsJ+jMQIg611fCTpNLBnjzgzPI8sVAKO5T4=; b=E6Sq7YPsXw1WXz0A5CdCQFPesb
	/hMK6bCrjCfKRdoo9ov8YNwBDvv8Lb1DJOSq30S4+dbjrRoEXc9PPDG3ku004rCe0fyffKOqUOx/a
	5DWyYPY6ywmkpdy0RqkLH/AvYdvBszor3ZRwBJXhZA6l3PS+owO0bpmPYMF345kjfLF8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xiXKJ-00000000499-43Kc;
	Tue, 29 Dec 2026 13:33:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xiXKI-00000000491-0blT
 for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 13:33:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=X6A68PNxcSMXXV3+5RkI49wkQCmtaN4udSc/prbaxI8=; b=bzD+1XbXZqWqFYZHcgDIJSCwI/
 aYicgbYIKe6rjChu32qKxBat6/Zy4gg+cOBLyHvXRGid7EojLB8uCxpzOh0JfIMeiACG5G0uB1k6B
 fGl+PIOo/LP/ucBPEQ8mhcI392qTSlVqeLUKCreEpt2R7rq0ZZDz5/jaTOwFOlQhq2KY=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=X6A68PNxcSMXXV3+5RkI49wkQCmtaN4udSc/prbaxI8=; b=TuCxseTP7F6IILEnQBNzurp8IK
 XhDXjd6zbRiRrRdfZGh2ZX4LKtS3PcXN4LHBFz4wNEEelyxaDG0QeqJQcx4JxDziA3TKBvVaSY8MG
 SS7wGQe2KfXekwtigiZo+ShkX35yCZljZUO5NUY3ngiY66Cq9sY0azWFoXbJ8z5er8nI=;
Received: from mail-wm1-f53.google.com ([209.85.128.53])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xiXKE-000000002pQ-0oDK for openvpn-devel@lists.sourceforge.net;
 Tue, 29 Dec 2026 13:33:17 +0000
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so43369505e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 29 Dec 2026 05:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798551188; x=1799155988; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=X6A68PNxcSMXXV3+5RkI49wkQCmtaN4udSc/prbaxI8=;
 b=YzUW8LSJw3X+MN64MjoaakLZ3fjoZx9zY/hjYFFPo6kDW0J5Z6iM7sHSdrF+MjmazZ
 bWoFrAEpn2Nh2yBXTZWv4HhcHKXHghlFA05SKvJWRSQi0QiTmaRN2WIVDC4RFjMxn7ks
 3Web4E02f2inhoxO6OB5SOaEd+RVm5soeJnWbW9ujLuhplXM8sZ+5gew577wmrAOhBpz
 Rn4ko/wGMARZsOTUFvYYCsihDLe47EKVKRb1BE/j5WmmutWzpoW1lVHyXwnHBDkQjWVq
 04HL649aXeche/YpF6Dl28vOob//t8WnCfpd/MhwjoOro0YNM3wHbKPYjGpHb44JjVEW
 3R0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798551188; x=1799155988;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=X6A68PNxcSMXXV3+5RkI49wkQCmtaN4udSc/prbaxI8=;
 b=O2AAMxQSzm1pRjUQgd4nqh/5q/aSSpGTbrsxXAL2LNQaMQ0DgwuLSzUmXW3UwIklct
 a2iGwBFtJbpshBP7al8WIYLRhXop9a0RZ4254y9TUP3bworvgWgHhL7OdI9I4ljGQ4h5
 j+LMMSuMHYKNjK94hMUsrb8qxkIVldjEtQNGWyNa6KY3Zufw8CobTFeiCVrMo0XX9hiM
 /gKwPQkN6iJ839tb0cbCDKaX20TMzttIIq0rQZj4LNGmWeBILPPMbqrcXLkiQK0qygaz
 tmgdJtiATPyxpM77/yTa2mmk4MdAPVcCLCMcQkA3x8CV0sEOXbJ8hFW5ayK+1Vaj9Amt
 H4aA==
X-Forwarded-Encrypted: i=1;
 AL+hErHuNhEMIGYf+QiWODiuTV5hH8H1pQ0IDr4NBtGS7ibwCgweV9yOT9xynERK+3f28wIKWBLlVROZGiWB2rBy@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHTWO3MJJ1ouN8H7J19XSPMHVIWOWhCSpqgsbq0lt9kJqIr8QcU
 zu0tYaWSwH7U4JNmH9Rs0ZnMXcQ1YJU//zsRQ334OgeoEItK8syrAl4/+oXLlUBG5/qHO2duHqV
 6JbL6+hIRSD/M3/qQk3JPhBcjnRRwZ/3x56dE07A/9tNuYwO/Ae7fqoWPccRZl9eEyM30579uHg
 y89QXStg==
X-Gm-Gg: AZFdTZdMaTT/PJgAPn2af4olDJ6wkL568kewKJBQ2PqYN2Fz46rPF/xMtzHLevggZ3O
 k4Nz6HwCIs9uDGE3y6LbJB03aJIu2Nq6CLfHEnhVZ6vRU4D0TGvYFC12R8DMdlr4sLCKNJrEUiW
 rF7rKrAs+zJEp0F1UjAzmmqd4zi0kDSii+lumno69BrFqHhBTW8VyyQXSwW6dQCmz2rBLfxiYzp
 rUXOLJynuL4RUx+NUobbEH6LlO9mgE8twozoTcop/5J3dioi3K1d1jE5Ecj7Ndv9S7+dZG1nIEp
 /wk53L32Jlh0XJrsllZCdNK3VKxoyCL4kHSZBAeEwEb78H5S2L/BzCyY3aCkt6P9Z6BqnfL9/Z7
 i0gw3o8ux+A7//NZRuNMaiPfYwpWLM7JCNlTGvl/dlxtMbscKqQG4UZBp0RMisi5dBWkA+voWpB
 flqBP37M6oh1xw9fl1MKZ7ZpUa+PC8xGBr8djpqsD2mil/w5yT6v20APBFo9MNlxzab3qBSDlwy
 dKCskyNegpd/7G0gKdgjDW3wlCUsS2bhDENduDxtd/wK275K0kgrQuBaFGGTuKwtnnk/qdlX9FZ
 3j0XGeKH1lVLioGHd6SwZME8p3Nr2oUnWvWI+sE3KSAZWcx8Ft1sh22vKhq38zLNjrT2XgMtPmM
 chroMoFWbgnQdecmrIxAik3+V+rpt9KJ41j/wDd2BKswtTh44UTMAUPz6oncOWxWZA+QvodKeNM
 j40pD5d7tLdHhvLFOyejxCxD7QF1ZJ7rew0lKw7g==
X-Received: by 2002:a05:600c:4e02:b0:4bc:3399:c9a6 with SMTP id
 5b1f17b1804b1-4bdcf8bfbb0mr393036405e9.16.1798551187380; 
 Tue, 29 Dec 2026 05:33:07 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f8c51sm800232765e9.6.2026.12.29.05.33.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 05:33:07 -0800 (PST)
X-Google-Original-From: "Hansaem Wi (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 29 Dec 2026 13:33:06 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 6
X-Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1
X-Gerrit-Change-Number: 2448
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2448?usp=email>
X-Gerrit-Commit: af1049ea4f2e6e55bd2602929aaf99b4f2e8777e
X-Gerrit-Comment-Date: Tue, 29 Dec 2026 13:33:06 +0000
In-Reply-To: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
References: <gerrit.1797643608000.I69b33fb29ea91fa010430de3ae357608fc780ac1@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3NjQzNjA4MDAwLkk2OWIzM2ZiMjllYTkxZmEwMTA0MzBkZTNhZTM1NzYwOGZjNzgwYWMxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <aece20eaaa4a582d1293817be8e430190c00f4e6-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 1.0 (+)
X-Headers-End: 1xiXKE-000000002pQ-0oDK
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
From: "Hansaem Wi \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: hansaemw@gmail.com, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, gert@greenie.muc.de
Cc: "Hansaem Wi \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============8827611553969392857=="
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8827611553969392857==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="WeT0/bZDkeU="; charset=UTF-8

--WeT0/bZDkeU=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Gert Doering=2E

Hansae=
m Wi has posted comments on this change by Hansaem Wi=2E ( https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2448?usp=3Demail )

Change subject: Keep crede=
ntial, key and config file contents out of stdio buffers
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 6:

Patch Set 6: reb=
ased straight onto master (6124831c), so this no longer sits on 2451=2E Tha=
t is what the review asked for with 'not rebased far enough'; the pool=2Ec =
cppcheck fix is in master already, so none of it is carried here=2E

No oth=
er change: the diff against Patch Set 5 is the rebase only=2E Built and tes=
ted on master at 6124831c with --enable-unit-tests --disable-dco --disable-=
lzo --disable-plugin-auth-pam: 21 tests pass, 0 fail, 3 skipped (t_server_n=
ull=2Esh, t_client=2Esh, t_net=2Esh, which need a network setup)=2E misc_te=
stdriver, options_parse_testdriver and user_pass_testdriver all pass=2E

Bu=
ild-Request went away with the new patch set, so it needs to be set again=
=2E


-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?us=
p=3Demail
To unsubscribe, or for help writing mail filters, visit https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Ger=
rit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I69b33fb29ea91=
fa010430de3ae357608fc780ac1
Gerrit-Change-Number: 2448
Gerrit-PatchSet: 6
G=
errit-Owner: Hansaem Wi <hansaemw@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <gert@greenie=
=2Emuc=2Ede>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-A=
ttention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Gert =
Doering <gert@greenie=2Emuc=2Ede>
Gerrit-Comment-Date: Tue, 29 Dec 2026 13:=
33:06 +0000
Gerrit-HasComments: No
Gerrit-Has-Labels: No

--WeT0/bZDkeU=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Gert Doering=2E </p>
<p>Hansaem Wi has =
posted comments on this change by Hansaem Wi=2E</p><p class=3D"blocks" styl=
e=3D"white-space: pre-wrap; word-wrap: break-word;">Patch Set 6: rebased st=
raight onto master (6124831c), so this no longer sits on 2451=2E That is wh=
at the review asked for with &#39;not rebased far enough&#39;; the pool=2Ec=
 cppcheck fix is in master already, so none of it is carried here=2E</p><p =
class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">No=
 other change: the diff against Patch Set 5 is the rebase only=2E Built and=
 tested on master at 6124831c with --enable-unit-tests --disable-dco --disa=
ble-lzo --disable-plugin-auth-pam: 21 tests pass, 0 fail, 3 skipped (t_serv=
er_null=2Esh, t_client=2Esh, t_net=2Esh, which need a network setup)=2E mis=
c_testdriver, options_parse_testdriver and user_pass_testdriver all pass=2E=
</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-wo=
rd;">Build-Request went away with the new patch set, so it needs to be set =
again=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2448?u=
sp=3Demail">View Change</a></p><ul style=3D"list-style: none; padding: 0;">=
</ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2448?usp=3Demail">change 2448</a>=2E To unsubscribe, or for help writing =
mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=
=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg=
/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=
=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2448?usp=3Demail"/><meta itemprop=3D"name" content=3D"Vi=
ew Change"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: =
comment </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
=
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"dis=
play:none"> Gerrit-Change-Id: I69b33fb29ea91fa010430de3ae357608fc780ac1 </d=
iv>
<div style=3D"display:none"> Gerrit-Change-Number: 2448 </div>
<div sty=
le=3D"display:none"> Gerrit-PatchSet: 6 </div>
<div style=3D"display:none">=
 Gerrit-Owner: Hansaem Wi &lt;hansaemw@gmail=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt=
;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Rev=
iewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourc=
eforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne=
 Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:no=
ne"> Gerrit-Attention: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt; </div>
=
<div style=3D"display:none"> Gerrit-Comment-Date: Tue, 29 Dec 2026 13:33:06=
 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: No </div>
<d=
iv style=3D"display:none"> Gerrit-Has-Labels: No </div>

</body></html>
--WeT0/bZDkeU=--


--===============8827611553969392857==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8827611553969392857==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8827611553969392857==--

