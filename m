Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116B9606A322
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mYDhUFKo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Ifg3DsKl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PBa6gSzG;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=R1mvwpo7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GKCo75SNKY32g8PlLwN/xKn1XDgoHXlXtDdBfD49iCI=; b=mYDhUFKo1W8euaI+DTTvZfH/jD
	haDXNQ+P52cGON7P9MleXfA3enoONYY0L79dj90/VBXuUefC6RzFOWHw1zF0fCkVUayI8vYWqg/ZK
	Baq6eMaS4fp0xMfLyETZhW6SZwa8JXSqZ86dhTAkciz5RyZcEtTl0LjiLb2iT7HAEnV4=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYOkS-0000000042C-3DI5;
	Tue, 01 Dec 2026 14:22:24 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYOkR-00000000425-0aXK
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:22:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LHrjrs6pgprPq+CoVyXHOp8UO4g1WJoFHZfbfhXrjpw=; b=Ifg3DsKlgORYuAaYlqzk1fex+r
 EfYUr+g9mvVJeTj7kBFkN+ehaCktmU4u/zr83iPENx3hk7zuWrX2UI1W4rMCzKziA1KDhfnPsUWV4
 sAfgLoyse8ff9CT1s5N6JKLeA2ezDtquot2xTyqaGMhwAYYB8jvCcI2fuZ5s7yVWj9Pk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=LHrjrs6pgprPq+CoVyXHOp8UO4g1WJoFHZfbfhXrjpw=; b=PBa6gSzGjYz1wyxCXefwqTtyLc
 WmOT56xAm+ZkoA61OG0MATcZbChVILis38bgvuMrMq7wydIhQc6iK33uWCPRUFjnWfQtJw5b6u1ch
 Tcr6iyDMOIFDIzxhxAxCbzOIuZ6BIWvzOhnb6SYH3KQ/c/i+SdyAMLmJyX1m7Y3cKpNU=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYOkP-000000001GO-1YL9 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:22:23 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so111203315e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 06:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796134935; x=1796739735; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=LHrjrs6pgprPq+CoVyXHOp8UO4g1WJoFHZfbfhXrjpw=;
 b=R1mvwpo7CGBmdxL8K2NYZQqzrV1o77r4cYTBdHOA7tZ8egXy3wLvZeXtGr6OVGLOb2
 PugBvJieez6jCJ0Z8sK7sfGfbp1t0SjLl+fjkw4ETqdVxbFsRa/r1GoS6dYETSn/JVjk
 rAHqWnj3q4LPVR2Bkbjxwe3+pHi40nhQP9ET/mH3aiWqjj/bQqjHDZQEgeSXDL55RINn
 d7BzYos7pXaKHV+gbNh4rKDXiDo/1w2lHGdo4h/D8es+VFGMrnwQLsr1SxpJlzaMyPc+
 nDPlPWfjzimkUOQkCOYpPxkeEHmRD3hVEbZsbU3VHN3g6X42o6qwlLtOJo37f3XBzhdP
 I86w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134935; x=1796739735;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=LHrjrs6pgprPq+CoVyXHOp8UO4g1WJoFHZfbfhXrjpw=;
 b=JhNh+4kw0Dh0UbOXBDQwZJaRw+eMLzGgT3VDBwdeUrhs5LkRU+fa0hdFBjcrVFJiAS
 HBqUATSDbtQ6avQHAzz90QOYsqr5F4VTjfpPnnOXVHLsbIL6haeczxvRDwMFlej6po5T
 pPg6ov4oy6DOLHC41ES+BsJrY+VZDDmo3STWTlhfBGKNFT+diwpq9mIgnRgH7/h2oOY+
 21/ihNAFC/QufGopJW8JTssO31msRmJa2q8bCkt09Ydmdt9fE3Fxzw60K/JC5OL7YvA/
 dI8IF89gmfp2M7ZnFtlmJEt4ucwK1syFUGmOM97yZealP6kisqZ7fMv7QDdWtigfWTqX
 yD4g==
X-Gm-Message-State: APuU4Z/W+5NrWfozMK+irvuBg/xWiw5jABvC58ZRYuUqqSj7971GSD9/
 Tw6/mapqihM6nZpaeMWmCm8ES8QKuW1Q8iI0myyo2JXWbZtfK4tl+8VPV/Pry8uBo6/Xe6OZ2m/
 Z31W4e4lUZGjWC1QAx0Rzp821Wtp7rwfbbIbt00sP9tT2Z8UVMFtaF5C46rROPXWGy504Ul2VO6
 NeNXuJ2g==
X-Gm-Gg: AZFdTZeT2HJIT9mVK1JWtl41wh+kQkPvh2mIHdNFOtprgSLNElr9Xwq2pGl2c9WycuN
 YEyUA0Jf6Mht/bpVTpel0OzfNkohdFYsSxQQlqs0Fu1y/RVwygFJ/GgVl89/t4oK1fVuyFjyGVP
 jROEal/pZXkdwGbA8shPXhKR+4+LnG/5JpM03I+F8PgrtHGtC9cJ/qmQjKwKDI7RGbJSWOvCF7a
 7LguSiiPsDhOX29unwqN8V9xRoOthH/Fjiw0a1QhB1lAC9rPJwxrxgxvJAxKW+iYA/WYDvG7lv9
 yvn72mRHyRmS1epRzUEFSH8chKlzQ2wuvC4eUqhgW/o8uBRGoGVFmiNTcFQflxfoF0fsHkO0sqB
 Kr2T2jKvv3zvGXC5CZtiZdMjgLHc4yYpWG8tUU92MOhfhpUHyG6yczzR2DKaBSMKhvDT/qSL3Uo
 uJUnnP9muiRuWFycnWRIXBG3Pp7iygwsoAf8x99TnJAnJ3X79+1rwSd+YAuNxaHDuGRNPdwrK7G
 Ykf53G+JMpV5YxTDuZPikQUEWK4aeGeB6pbWzLdVdwoMh6hzFp5fn7XrW7yp61oeoRpEPJSbttr
 H//Gnrh12OOdMbtZ+QZFUDydBhO2zQyYJqO9r/zEbXa0dk+zCGfHEvEiswLn20YHSZjRYFFLcQJ
 sYFbEahAUJUvba6RQh/4Dh6UMt/J4TvU90KDT77N5BJDqPXQcUKBL2OwA1rPrWWkbnOW32D+WIU
 KMT2BGU/5/4Bxl/g==
X-Received: by 2002:a05:600c:638f:b0:4bb:7581:2bb9 with SMTP id
 5b1f17b1804b1-4bb8892692dmr686892605e9.22.1796134934481; 
 Tue, 01 Dec 2026 06:22:14 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9846sm1178427995e9.11.2026.12.01.06.22.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:22:14 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 14:22:12 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b
X-Gerrit-Change-Number: 2368
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2368?usp=email>
X-Gerrit-Commit: 7d4351e84b4c3b204448de76ea5b8ce834515a65
In-Reply-To: <gerrit.1795963604000.Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b@gerrit.openvpn.net>
References: <gerrit.1795963604000.Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTYzNjA0MDAwLkliODhjZWM2ZWI2NzljYTU2YTdmNzJmYmVmZWJmZjA2M2VhZjdjODNiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <18fa02e53ade589b8cc8e3abefb83c8dd717c375-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYOkP-000000001GO-1YL9
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: CMake: drop the
 no-op --wrap=parse_line for test_networking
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7042293402809709392=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7042293402809709392==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="RsbeG4JAzNk="; charset=UTF-8

--RsbeG4JAzNk=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2368?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Frank Lichtenheld


Change subject: CMake: drop the no-o=
p --wrap=3Dparse_line for test_networking
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

CMake: drop the no-op --wrap=3Dparse_line for =
test_networking

test_networking defines no __wrap_parse_line() and none of=
 its sources
call parse_line()=2E The autotools networking_testdriver never=
 had the
flag=2E

Change-Id: Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b
Sign=
ed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Frank Lichtenh=
eld <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/2368
Message-Id: <20261130221558=2E27057-1-gert@greenie=2Emuc=2Ed=
e>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=
=2Enet/msg42290=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede=
>
---
M CMakeLists=2Etxt
1 file changed, 0 insertions(+), 1 deletion(-)


 =
 git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/68/2368/2=


diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt
index f365b44=2E=2Ed9a03=
69 100644
--- a/CMakeLists=2Etxt
+++ b/CMakeLists=2Etxt
@@ -999,7 +999,6 @@=

         )
 
     if (TARGET test_networking)
-        target_link_options=
(test_networking PRIVATE -Wl,--wrap=3Dparse_line)
         target_compile_o=
ptions(test_networking PRIVATE -UNDEBUG)
         target_link_libraries(tes=
t_networking PUBLIC ${RESOLV_LIBRARIES})
         target_sources(test_netwo=
rking PRIVATE

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2368?usp=3Demail
To unsubscribe, or for help writing mail filters, visit =
https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: ne=
wpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I=
b88cec6eb679ca56a7f72fbefebff063eaf7c83b
Gerrit-Change-Number: 2368
Gerrit-=
PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerr=
it-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Fra=
nk Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-=
devel@lists=2Esourceforge=2Enet>

--RsbeG4JAzNk=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2368?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Frank Lichtenheld</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">CMake: drop the no-op --wrap=3Dparse_line for test_networking<br><br>te=
st_networking defines no __wrap_parse_line() and none of its sources<br>cal=
l parse_line()=2E The autotools networking_testdriver never had the<br>flag=
=2E<br><br>Change-Id: Ib88cec6eb679ca56a7f72fbefebff063eaf7c83b<br>Signed-o=
ff-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Frank Lic=
htenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2368<br>Message-Id: &lt;20261130221558=2E27057-1-ge=
rt@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-=
devel@lists=2Esourceforge=2Enet/msg42290=2Ehtml<br>Signed-off-by: Gert Doer=
ing &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M CMakeLists=2Etxt<br>1 file =
changed, 0 insertions(+), 1 deletion(-)<br><br></pre><pre class=3D"blocks" =
style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull=
 ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/68/2368/2</pre><pr=
e style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>=
diff --git a/CMakeLists=2Etxt b/CMakeLists=2Etxt</span><br><span>index f365=
b44=2E=2Ed9a0369 100644</span><br><span>--- a/CMakeLists=2Etxt</span><br><s=
pan>+++ b/CMakeLists=2Etxt</span><br><span>@@ -999,7 +999,6 @@</span><br><s=
pan>         )</span><br><span> </span><br><span>     if (TARGET test_netwo=
rking)</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        target_=
link_options(test_networking PRIVATE -Wl,--wrap=3Dparse_line)</span><br><sp=
an>         target_compile_options(test_networking PRIVATE -UNDEBUG)</span>=
<br><span>         target_link_libraries(test_networking PUBLIC ${RESOLV_LI=
BRARIES})</span><br><span>         target_sources(test_networking PRIVATE</=
span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2368?usp=3Demail">change 2368</a>=2E To unsubscribe, or for hel=
p writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/set=
tings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"http://sch=
ema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemtype=3D"http=
://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2368?usp=3Demail"/><meta itemprop=3D"name" con=
tent=3D"View Change"/></div></div>

<div style=3D"display:none"> Gerrit-Mes=
sageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Project: o=
penvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>
<di=
v style=3D"display:none"> Gerrit-Change-Id: Ib88cec6eb679ca56a7f72fbefebff0=
63eaf7c83b </div>
<div style=3D"display:none"> Gerrit-Change-Number: 2368 <=
/div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"=
display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-R=
eviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div styl=
e=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Esour=
ceforge=2Enet&gt; </div>

</body></html>
--RsbeG4JAzNk=--


--===============7042293402809709392==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7042293402809709392==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7042293402809709392==--

