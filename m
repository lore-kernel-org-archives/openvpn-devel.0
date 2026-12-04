Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78505606A322
	for <openvpn-devel@archiver.kernel.org>; Fri,  4 Dec 2026 13:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=XMfSbdL3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=d4mHFXjE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=d/jHZilj;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Dg80ryvA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O+sygyqcqvhpYW1stkhX4YItOMJyhv+zhXiFqNU4jgM=; b=XMfSbdL3PrljkTmMpZocp5uoPX
	cvXGvq39+raMY7YoQNkVBFpo6/kZoQUeuRIDYsSvYtTfyvG/LCZufmtdfw56Q9aXrKwZeYisJp1Kz
	28B/SKiYZi36wWOocNnpGmcqyVvZvTm7JJY7OszBkK2zyxV2uGb8hg0FPe7JL6tG2uDo=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xZSu4-000000003Gs-3g0d;
	Fri, 04 Dec 2026 13:00:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xZSu3-000000003Gj-1DW8
 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 13:00:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PXtprOeT1IBnAL5c2MgeVYFjjJWlvXGWfXaChBsAXrc=; b=d4mHFXjEUineQsP5EgbPVh63qD
 9duiwcPnpBaVDwddotOG9DqS0orgYz2MKFoKD7OnNqToOzEprBPqCZ4RD2ppVds9QZmP6HcZIfHw7
 11RGtcoBWEuXoIJgd+MzdI9rLBWXtg+rH11pocppJgKqeNtqOObz/Zc+BS9BO/2T+ICM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=PXtprOeT1IBnAL5c2MgeVYFjjJWlvXGWfXaChBsAXrc=; b=d/jHZiljBYVNzqM+FPlzAkLRxB
 bl1pLzd5ov7TrwBZBRhjLTaa/fFnsMwmyCucwsTOHgOFeGQh3aTCVeMcjSRUgwbesyAtBtatvDaZC
 7AW5JDvWkvh028huW8CO3Fc4nbyuWdQFAgjW0skV0iboenD74ikChDqQgmEX1pzS7Avo=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xZSu2-000000000Uc-2Yd4 for openvpn-devel@lists.sourceforge.net;
 Fri, 04 Dec 2026 13:00:43 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso391883f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 04 Dec 2026 05:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796389236; x=1796994036; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=PXtprOeT1IBnAL5c2MgeVYFjjJWlvXGWfXaChBsAXrc=;
 b=Dg80ryvAg5pTlxzXUcjqngnNQ/azBr2rGgTmguP8k27D2Gv0xDwklnOxihtusdMlPR
 Sm5wnCMwe6RQPNGqyuGF3ll8lfhx0XGazZPxzEp/rWeQfiVFW3a1OQE6JIzL1mpMpTY9
 iIHjNPWxgLoJtkHBqZldqE22gij7M5JsDrtbrJvdo/Hxk9aqKtIzsO3A3nrogijfeBy9
 cni76sKp+ultTucO5GfAezHEt8PLEmgmra+OqaT75YNxz9ZXc5I4OUHJe12eBcJVTGrF
 bk8apTYKyuThS/DWw255JgbLe/cGlbLV4LWsoCtbNq+abwrhRn4P4sZ36ZcuEgPKj8vM
 APZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389236; x=1796994036;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=PXtprOeT1IBnAL5c2MgeVYFjjJWlvXGWfXaChBsAXrc=;
 b=vAK3cwBStz7fpLcN47hwVJ9qCioBk6UL8sHFjf5VwnB22ot7j9jSwjnAmiuYPffDr6
 OAyKyk/IhSGKwQDkV0+Gv68jBU4R13rIBB4QGKwIWYQvk1kys6mvbf+7OSdZfeFGd8Ms
 2gDJExbyb8kNYQzai7aaDLIkF46RcbiObdW7VUuwFp9yDOU2pqKSd887AaUIWPwvXjTC
 T5LV3lPgV6PG0e8nRgpcjoqKdM7J0ZEFG5K8EG3mES5e/zTBm+YcS5lraSzzZyeUp1DK
 jBfTOSPKUe5ESVyojUMr/+4BxfeU4lxOLxexpWd6+iIWg43WZvUqs8gS/xzQoGA3Yr5+
 l9dw==
X-Forwarded-Encrypted: i=1;
 AL+hErHq3LddUqNI/bx2WR9Pabo0ENFusVSx37A4nzzBVo5Ys3V2abqYStlSJYD9R+xywMCJlay7OVyyhaRXtJUa@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEI04Ygg6Ct/XGbatHCLnF0G4xK0NP/ZorR4OyIF6cpwGun3hnM
 a8Or51KywnWX/hlG2JKfdVsKWHLIVQZqVkPGBbHv4/Y2RUgMgO39pzhtlDe0eOcJrYYhSlwws2d
 l8aIe65M09vMeHhLz6X0PPdb1QQv3+SjQpoFJL8SpoCmBklmGzVbXavsCqvLPHXoxlHPJ
X-Gm-Gg: AZFdTZed+TcgQKJZCukqdLl4/ILlBb0wmH8DD2kVsNqMQ2mvmh4e+MB7qDnJx24M+6/
 MP6W9p7ndSKCEnQzXIFKZ8ysgZ1Hen4kvatTCqEZ5vmknJpaeGd99Lsf6d5uqF/lHh4jDnUoFs8
 Q8ySiajLiZPCCRG74HZkhoZt+Gmlm/PTAqTYDEq+QCrKxUJ1lPQ7oS29Q/DBOXtszEF8lyuwO+k
 wi/PwiXTRtT369MbSF29sx4HRtvhMlDPGcb+hKpTqrAHJtGuM3tb27+Uak78Sz5wMTRVc0s2oxz
 rNR/u9RJJFF+6BjgJuV0Cqw6D+yVYIbdQq5jFIAquj8tWE88WZj/807JQGO8lGSjLrhK/g5y0qq
 sFlL8+9GbSzFJQeUEl2tXLWeQWyvEvozhWsqpdXKbSDwLt1mvOE/nVYuZhC2X6amufXaafwe+VH
 IOJnDrMYkY1WJdUy/dqMKBhncOl+MBCUVPD1NoCd2aZDYvE1s/V+YUBinvNlHJi8CpRI6p7p8oe
 Iayt2zc9zrpGRp3Sv1VV85ahOqZQJRsabsdcAX4sG5uuPpFFT/B7ZNg0zZDi8U77xWaybWjv77T
 LhTBaAcoDYXYo1bd7B56tggP8PUNRs3xThqOnqI3AMl/iq1JZUF7+v2OmLO3wqg/Vx7Sz8U2Ahx
 A8xT93yXsbjqiO2Q7MTF840SaUkkAaN9a1mZ6n7wVaM6Lurc0qeUeOPiCada59TYzXsaAllO9B8
 KnMNi+VqCLFTgvsw==
X-Received: by 2002:a05:6000:4b10:b0:48f:d7cd:a5ac with SMTP id
 ffacd0b85a97d-4d1dd2ba135mr4020546f8f.0.1796389235841; 
 Fri, 04 Dec 2026 05:00:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1738cfb80sm5242454f8f.36.2026.12.04.05.00.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:00:32 -0800 (PST)
X-Google-Original-From: "Aravind O R (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Fri, 4 Dec 2026 13:00:30 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 4
X-Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2
X-Gerrit-Change-Number: 2213
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2213?usp=email>
X-Gerrit-Commit: 5b126b617b64c26855991197fb702340b2794c72
X-Gerrit-Comment-Date: Fri, 4 Dec 2026 13:00:30 +0000
In-Reply-To: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
References: <gerrit.1794933726000.I8fe2cbeadde3bad2185c4cee824ed2fe307e29e2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTMzNzI2MDAwLkk4ZmUyY2JlYWRkZTNiYWQyMTg1YzRjZWU4MjRlZDJmZTMwN2UyOWUyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <a13e19857e3b2df66efb825245cb2be988459a34-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xZSu2-000000000Uc-2Yd4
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
Content-Type: multipart/mixed; boundary="===============7994894342774306913=="
X-Spam-Status: No, score=-1.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MISSING_HEADERS,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7994894342774306913==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="HfPlUMFeZD0="; charset=UTF-8

--HfPlUMFeZD0=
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


Patch Set 4:

(1 comment)

File configu=
re=2Eac:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213/comment/f9fb84a2_=
71ea0dec?usp=3Demail :
PS4, Line 1295: # (ac_c_werror_flag, as AC_LANG_WERR=
OR sets it), so if the user's flags
> Does this `ac_c_werror_flag` mention =
still make sense here? It does not seem to *do* anything, does  [=E2=80=A6]=

It does something, but the comment did not say what, so patch set 5 reword=
s it=2E With ac_c_werror_flag set, AC_LINK_IFELSE treats any output on stde=
rr as a failure (ac_fn_c_try_link in the generated configure: `test -z "$ac=
_c_werror_flag" || test ! -s conftest=2Eerr`)=2E That is what catches linke=
r warnings: GNU ld and lld only warn about an unknown -z option, and the li=
nk succeeds with or without -Werror=2E

None of the three lines is dead=2E =
The macro saves the variable, sets it for its one link test and puts the ol=
d value back, so the checks that follow see what they saw before (empty by =
default, so warnings are ignored)=2E AC_LANG_WERROR would apply to the rest=
 of configure and cannot be undone=2E AC_PROG_CC's own -g check saves, sets=
 and restores ac_c_werror_flag the same way=2E

You can see it with the rea=
l linkers: with GNU ld or lld, `=2E/configure LDFLAGS=3D-Wl,-z,bogus` says =
no to every hardening flag=2E With ac_c_werror_flag set to "" instead of "y=
es" in the generated configure, 7 of them say yes=2E



-- 
To view, visit =
https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail
To unsubscribe,=
 or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project: openvpn
Gerr=
it-Branch: master
Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe307e29=
e2
Gerrit-Change-Number: 2213
Gerrit-PatchSet: 4
Gerrit-Owner: Aravind O R =
<aravindor@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit=
-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Attenti=
on: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Licht=
enheld <frank@lichtenheld=2Ecom>
Gerrit-Comment-Date: Fri, 04 Dec 2026 13:0=
0:30 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: No
Comment-In-Reply-T=
o: Frank Lichtenheld <frank@lichtenheld=2Ecom>

--HfPlUMFeZD0=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>Aravind O =
R has posted comments on this change by Aravind O R=2E</p><p><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail">View Change</a></=
p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D=
"margin: 0; padding: 0;"><p>File configure=2Eac:</p><ul style=3D"list-style=
: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=
=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvp=
n/+/2213/comment/f9fb84a2_71ea0dec?usp=3Demail">Patch Set #4, Line 1295:</a=
> <code style=3D"font-family:monospace,monospace"># (ac_c_werror_flag, as A=
C_LANG_WERROR sets it), so if the user&#39;s flags</code></p><p><blockquote=
 style=3D"border-left: 1px solid #aaa; margin: 10px 0; padding: 0 10px;">Do=
es this `ac_c_werror_flag` mention still make sense here? It does not seem =
to *do* anything, does  [=E2=80=A6]</blockquote></p><p class=3D"blocks" sty=
le=3D"white-space: pre-wrap; word-wrap: break-word;">It does something, but=
 the comment did not say what, so patch set 5 rewords it=2E With ac_c_werro=
r_flag set, AC_LINK_IFELSE treats any output on stderr as a failure (ac_fn_=
c_try_link in the generated configure: `test -z &quot;$ac_c_werror_flag&quo=
t; || test ! -s conftest=2Eerr`)=2E That is what catches linker warnings: G=
NU ld and lld only warn about an unknown -z option, and the link succeeds w=
ith or without -Werror=2E</p><p class=3D"blocks" style=3D"white-space: pre-=
wrap; word-wrap: break-word;">None of the three lines is dead=2E The macro =
saves the variable, sets it for its one link test and puts the old value ba=
ck, so the checks that follow see what they saw before (empty by default, s=
o warnings are ignored)=2E AC_LANG_WERROR would apply to the rest of config=
ure and cannot be undone=2E AC_PROG_CC&#39;s own -g check saves, sets and r=
estores ac_c_werror_flag the same way=2E</p><p class=3D"blocks" style=3D"wh=
ite-space: pre-wrap; word-wrap: break-word;">You can see it with the real l=
inkers: with GNU ld or lld, `=2E/configure LDFLAGS=3D-Wl,-z,bogus` says no =
to every hardening flag=2E With ac_c_werror_flag set to &quot;&quot; instea=
d of &quot;yes&quot; in the generated configure, 7 of them say yes=2E</p></=
li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/2213?usp=3Demail">change 2213</a>=2E To unsubscribe, or for =
help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://=
schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"h=
ttp://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2213?usp=3Demail"/><meta itemprop=3D"name" co=
ntent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Me=
ssageType: comment </div>
<div style=3D"display:none"> Gerrit-Project: open=
vpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Id: I8fe2cbeadde3bad2185c4cee824ed2fe3=
07e29e2 </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2213 </di=
v>
<div style=3D"display:none"> Gerrit-PatchSet: 4 </div>
<div style=3D"dis=
play:none"> Gerrit-Owner: Aravind O R &lt;aravindor@gmail=2Ecom&gt; </div>
=
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn=
@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Fra=
nk Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display=
:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Ene=
t&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &l=
t;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit=
-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div s=
tyle=3D"display:none"> Gerrit-Comment-Date: Fri, 04 Dec 2026 13:00:30 +0000=
 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div st=
yle=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"display:no=
ne"> Comment-In-Reply-To: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;=
 </div>

</body></html>
--HfPlUMFeZD0=--


--===============7994894342774306913==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7994894342774306913==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7994894342774306913==--

