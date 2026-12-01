Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5DB606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=TwtQZBBo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=gLcFG7kG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fpm4IO46;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=e06XhTvn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y6uRtXjPr6Iw8O/+W+evi6gfJCiKT36awcz6VeBMDNY=; b=TwtQZBBo+hq70RorT2/wqg0q+t
	KnurfsGj7lKeP8sHffEFgqAoLY7SwjjOa16rfqErptitKguuYElOkqTEG8HVOSroL5AMpPGPfd3aQ
	s1RCqmk4hLCdbO0IG3wQn5aBIuYpF9TCKCs+41YbKfkzc8y0d9EmspIFGu2eJGF+pG/s=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYOuS-00000000469-185u;
	Tue, 01 Dec 2026 14:32:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYOuP-0000000045v-3jBb
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:32:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vwDHrBRyMbIxzSwkPuWmJvimGGev+40wpRBmXtcZHbQ=; b=gLcFG7kGF2q7VKw554fukyxtWO
 y1608bdi1on71lgLIpQXm5WfI/xFXG26LKPmQ5Aswuj17GB4Dq8InoDjLXWOr56WAD4z4PESW/ah2
 wDGrOfR77wQn40UT0lLB+p/qxrzU4pxh4RPG8XxUHVtjGrHAltZGC/xlonqmJyb51uAM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=vwDHrBRyMbIxzSwkPuWmJvimGGev+40wpRBmXtcZHbQ=; b=fpm4IO46MglfI+JpL4T9B6Sffk
 lQL1cU5hprKe3tePDXpeTWspwXYtKRuIKn0qi5k98wslGgGIfxpPwnmpU+JN/jMxOSToYpJD+vaUM
 0DNSCPu+BxLSl1fDJCA1m/CtNlvPzvv2inBNZA+HJ4Jo2kPgc46LdRNj98fAXteuHdBU=;
Received: from mail-wr1-f41.google.com ([209.85.221.41])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYOuD-000000005Ix-22gw for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:32:31 +0000
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so11313820f8f.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 06:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796135543; x=1796740343; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vwDHrBRyMbIxzSwkPuWmJvimGGev+40wpRBmXtcZHbQ=;
 b=e06XhTvnPk4LS5ee2NymQ+WJ6av9hL6KITt3MxF9QQkb/OqRYjT77cZDnZn/+tOTzq
 EKz9wH3pfPvgSL6JL/uZXrftvBGHmDqCOVt9ZcJjvLvqIxZOQ0TGLi1VTtA5ApJZc8ww
 68qfXv4IAr3pDeN+Ife5rescAd4ZJNW6kAiG+tS2ubYjRSjkmke/edpbic2ixVyhW2ob
 9KRaARms3nSV+K5upu6Pw6VuXFSuI5MY9aIsOuKOtqH96wRUWvuyLiEgMt8IVvtA93Rb
 qW2jydbh/cl7p5yG1SMIocAcWaJEXr/XUgWBaVAu7yxEmqvHolfq9EsR8ixzH1vQlk6b
 N3nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135543; x=1796740343;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=vwDHrBRyMbIxzSwkPuWmJvimGGev+40wpRBmXtcZHbQ=;
 b=RVkqtQLgD+4z8OdzSGtHPIxa1Oqtbqn1DHeLFUbFDJjfvNYzI3M1/c3hRU+PJFcexh
 BD0U76v14T8C7dVfXDgpd4NoMwwZSCAwmMPdp5w2iw9SsTAIzoq5TwlXJr3Lb+gtw9fu
 5rmpAkIZI+va4aEYGwXjzHtrHuX3AThbxhrKj7XMOJj/YROYTMXvj1NDchijQvfv4bEC
 3uVmhGFr4qVi4m7zKdwcd4qVUu2dkd14zXKNZhRpcMLsopyNPEEkobo9npz7qOC1HDRz
 qYH5keSPNyw7Sp3QAZjQm83TjAJsR1WEBWvaQ8zXaEyKGcXZOW3rENBO1CVLi3NNW15s
 H48Q==
X-Gm-Message-State: APuU4Z/Gww4LjjL/ffkR7OSf5xE62LMPfWt8Og4hP7WWu+26uo5r7fzE
 SCfvONA4Tn9gXbXQHjWum1QaqeG99z1Pgn9xtQZyFLBV+9kUqwuGcic7HMm3smmi9WHM2yhtleS
 F9H9urpYCCBX/VwUzmjJUVmvlzZ5YuOjbwtMQiRzNm6pARhr5SJ8NdTHMXO0EruoxT+YJ
X-Gm-Gg: AZFdTZcDzIne1zePB33PlIuv3eGsGNr2oyko7EquXeNDD1rEwJVIERmerXA70q1rr2i
 jeJDP1Va0JVkyDGRPZh7xyNHrO7yH48JoJRBHPt6KVBFP/pBGIMwH9T3K3IvDy1xuaNAlB2HUhb
 PB0QySzbr1Hcq7zOHZ0XV+0Z34eRBjhyi0A17w1kxgBqw+mExIVG2IzvYyLV3W6rTjPs2JFYKEP
 jSrU5AZ/l4NRl7uGruUTCH5WyCd+8zCSNVI+NVT+a3/zWeYJlBGqgDyO5nYGqj3v9RfpiXn1k1/
 xLdAPWhv0Kj/MmreTtn1NMbDKei60IfLR/1zRqwLUPu/C/qZ+vgN4K+KQ7q3kykZ83WhcO9OCQW
 fgucpeS72NoePnLcG2Gyj6pw3Wm19Tyh6oB4Omk1Wb9a78no56FW+Y7w6Wu9z/CjpHbLnreszHG
 B2lAWngsBbcTW+IUFpWeDRKuGcOHFTZ4wfYbDtSq2D3Vgh47YqJmePyHyTFQIKLmCWrYvaIB4/v
 LPT0DgLOWQ5XUrvQ6FzEnFWD1RbjwsGuzLexjFp3e3FAChZYhMAT49mSOFxbyo0m2iWzYtVLllH
 JI05rMPNNcL0RjeYGF2Op/icRSEZw7nA1WTD4630+GOlYxIIYM1+WQ0UEdcxWeu36FfS67aN9mi
 hkE+kMbLj1nlBjBoEE+y4vUWy1BLdWaJyj3jQObP8YWqrKju+BKPndaqWimBhQctN5EaE+K8tMm
 ld5f491+FvHqpq+w==
X-Received: by 2002:a05:6000:12d1:b0:490:9af:d49b with SMTP id
 ffacd0b85a97d-4abb4f59826mr54741114f8f.53.1796135542278; 
 Tue, 01 Dec 2026 06:32:22 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110c3csm68556452f8f.36.2026.12.01.06.32.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:32:21 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 14:32:21 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>,
 Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7
X-Gerrit-Change-Number: 2370
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2370?usp=email>
X-Gerrit-Commit: 0cba796f43a736480276e9b4b2f3a7a2e807a0aa
In-Reply-To: <gerrit.1795976493000.I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7@gerrit.openvpn.net>
References: <gerrit.1795976493000.I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTc2NDkzMDAwLkk3ZTg1NDQyYzZkNzMwOWI5MGUxOGEwY2VkN2FlNzA5YjI2YzZkZmM3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1b15d3365d7d1dc1a42e9c3a407bf3be51de629b-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYOuD-000000005Ix-22gw
Subject: [Openvpn-devel] [S] Change in openvpn[master]: tapctl: use
 delete_device() to remove a half-created adapter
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
Content-Type: multipart/mixed; boundary="===============1076957788900334748=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1076957788900334748==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="AQV9+2obzFs="; charset=UTF-8

--AQV9+2obzFs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2370?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Frank Lichtenheld


Change subject: tapctl: use delete_d=
evice() to remove a half-created adapter
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

tapctl: use delete_device() to remove a half-c=
reated adapter

tap_create_adapter() open-coded delete_device() on its clea=
nup path=2E

Change-Id: I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7
Signed-of=
f-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Frank Lichtenheld <=
frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2370
Message-Id: <20261130221627=2E27132-1-gert@greenie=2Emuc=2Ede>
UR=
L: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet=
/msg42291=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
=
M src/tapctl/tap=2Ec
1 file changed, 1 insertion(+), 30 deletions(-)


  gi=
t pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/70/2370/2

d=
iff --git a/src/tapctl/tap=2Ec b/src/tapctl/tap=2Ec
index 76ec569=2E=2E672b=
d2d 100644
--- a/src/tapctl/tap=2Ec
+++ b/src/tapctl/tap=2Ec
@@ -755,36 +75=
5,7 @@
     if (dwResult !=3D ERROR_SUCCESS)
     {
         /* The adapter=
 was installed=2E But, the adapter ID was unobtainable=2E Clean-up=2E */
- =
       SP_REMOVEDEVICE_PARAMS removedevice_params =3D {
-            =2ECla=
ssInstallHeader =3D {
-                =2EcbSize =3D sizeof(SP_CLASSINSTALL=
_HEADER),
-                =2EInstallFunction =3D DIF_REMOVE,
-            =
},
-            =2EScope =3D DI_REMOVEDEVICE_GLOBAL,
-            =2EHwProf=
ile =3D 0,
-        };
-
-        /* Set class installer parameters for DIF=
_REMOVE=2E */
-        if (SetupDiSetClassInstallParams(hDevInfoList, &devi=
nfo_data,
-                                         &removedevice_params=2E=
ClassInstallHeader,
-                                         sizeof(SP_REM=
OVEDEVICE_PARAMS)))
-        {
-            /* Call appropriate class insta=
ller=2E */
-            if (SetupDiCallClassInstaller(DIF_REMOVE, hDevInfoL=
ist, &devinfo_data))
-            {
-                /* Check if a system r=
eboot is required=2E */
-                check_reboot(hDevInfoList, &devinf=
o_data, pbRebootRequired);
-            }
-            else
-            {
=
-                msg(M_NONFATAL | M_ERRNO, "%s: SetupDiCallClassInstaller(D=
IF_REMOVE) failed",
-                    __FUNCTION__);
-            }
-   =
     }
-        else
-        {
-            msg(M_NONFATAL | M_ERRNO, "%s:=
 SetupDiSetClassInstallParams failed", __FUNCTION__);
-        }
+        d=
elete_device(hDevInfoList, &devinfo_data, pbRebootRequired);
     }
 
 clea=
nup_hDevInfoList:

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/open=
vpn/+/2370?usp=3Demail
To unsubscribe, or for help writing mail filters, vi=
sit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType=
: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-I=
d: I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7
Gerrit-Change-Number: 2370
Ger=
rit-PatchSet: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
=
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer:=
 Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <open=
vpn-devel@lists=2Esourceforge=2Enet>

--AQV9+2obzFs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2370?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Frank Lichtenheld</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">tapctl: use delete_device() to remove a half-created adapter<br><br>tap=
_create_adapter() open-coded delete_device() on its cleanup path=2E<br><br>=
Change-Id: I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7<br>Signed-off-by: Razv=
an Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Frank Lichtenheld &l=
t;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2370<br>Message-Id: &lt;20261130221627=2E27132-1-gert@greenie=
=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@list=
s=2Esourceforge=2Enet/msg42291=2Ehtml<br>Signed-off-by: Gert Doering &lt;ge=
rt@greenie=2Emuc=2Ede&gt;<br>---<br>M src/tapctl/tap=2Ec<br>1 file changed,=
 1 insertion(+), 30 deletions(-)<br><br></pre><pre class=3D"blocks" style=
=3D"font-family: monospace,monospace; white-space: pre-wrap;">git pull ssh:=
//gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/70/2370/2</pre><pre sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff =
--git a/src/tapctl/tap=2Ec b/src/tapctl/tap=2Ec</span><br><span>index 76ec5=
69=2E=2E672bd2d 100644</span><br><span>--- a/src/tapctl/tap=2Ec</span><br><=
span>+++ b/src/tapctl/tap=2Ec</span><br><span>@@ -755,36 +755,7 @@</span><b=
r><span>     if (dwResult !=3D ERROR_SUCCESS)</span><br><span>     {</span>=
<br><span>         /* The adapter was installed=2E But, the adapter ID was =
unobtainable=2E Clean-up=2E */</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-        SP_REMOVEDEVICE_PARAMS removedevice_params =3D {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-            =2EClassInstallHead=
er =3D {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             =
   =2EcbSize =3D sizeof(SP_CLASSINSTALL_HEADER),</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-                =2EInstallFunction =3D DIF_REMOV=
E,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            },</spa=
n><br><span style=3D"color: hsl(0, 100%, 40%);">-            =2EScope =3D D=
I_REMOVEDEVICE_GLOBAL,</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-            =2EHwProfile =3D 0,</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        };</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        /* Set class =
installer parameters for DIF_REMOVE=2E */</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-        if (SetupDiSetClassInstallParams(hDevInfoList, =
&amp;devinfo_data,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
                                      &amp;removedevice_params=2EClassInsta=
llHeader,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =
                             sizeof(SP_REMOVEDEVICE_PARAMS)))</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-            /* Call appropriate class installer=
=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            if =
(SetupDiCallClassInstaller(DIF_REMOVE, hDevInfoList, &amp;devinfo_data))</s=
pan><br><span style=3D"color: hsl(0, 100%, 40%);">-            {</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-                /* Check if a sy=
stem reboot is required=2E */</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-                check_reboot(hDevInfoList, &amp;devinfo_data, pbReb=
ootRequired);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
    }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            else=
</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            {</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-                msg(M_NONFATA=
L | M_ERRNO, &quot;%s: SetupDiCallClassInstaller(DIF_REMOVE) failed&quot;,<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-                    __=
FUNCTION__);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-         =
   }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><=
br><span style=3D"color: hsl(0, 100%, 40%);">-        else</span><br><span =
style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-            msg(M_NONFATAL | M_ERRNO, &quot;%s: Se=
tupDiSetClassInstallParams failed&quot;, __FUNCTION__);</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+        delete_device(hDevInfoList, &amp;devinfo_da=
ta, pbRebootRequired);</span><br><span>     }</span><br><span> </span><br><=
span> cleanup_hDevInfoList:</span><br></pre><p>To view, visit <a href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2370?usp=3Demail">change 2370</a>=
=2E To unsubscribe, or for help writing mail filters, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div it=
emscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itempr=
op=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D=
"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2370?usp=3Demail"/=
><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=
=3D"display:none"> Gerrit-MessageType: newpatchset </div>
<div style=3D"dis=
play:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Ger=
rit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I7=
e85442c6d7309b90e18a0ced7ae709b26c6dfc7 </div>
<div style=3D"display:none">=
 Gerrit-Change-Number: 2370 </div>
<div style=3D"display:none"> Gerrit-Patc=
hSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojoc=
aru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerri=
t-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div sty=
le=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenhe=
ld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &=
lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--AQV9+2obzFs=--


--===============1076957788900334748==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1076957788900334748==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1076957788900334748==--

