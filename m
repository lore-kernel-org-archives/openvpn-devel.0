Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE4D0606A320
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PIBT/eJQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=KAN1hNGQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=UUuz4hG1;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XtlkgKY7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HuXIP2ZqinRQLXEwQWAwtuMK/yp+fd4Hd9yh7oOPLqQ=; b=PIBT/eJQghRyKUg5diALoTxMJ9
	bQl0jS7b0K/eBB36dLb5Q7F8qTCNHtavw+ru1U4NIABVnwlbrfx8uVkHlyQjl3yZZRL9d5Pj9hzaZ
	r5/ng07b3PWUixjcN6bW13t66JBtW1FlR/QdaPGQOahoDO4AgzOubTP9JahsRvDBwUoA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYOuS-000000004Jl-2GUg;
	Tue, 01 Dec 2026 14:32:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYOuP-000000004JZ-3jJK
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:32:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eKvDgxBvPopF28GuSP8ogKQW6oYT1l5WB8J0esNDq8A=; b=KAN1hNGQY+9rBHc0/NYMniCuWj
 NdP08G9Gn8yrRoC9KjWFgJxoFaT05iwfu2hzJnN1CjAVq32/5vCmMcm+ojXOW0sQ7Qey5XQd/UnFQ
 K+O731W66weeX1UZzQF7zhlGgMj0hdmE3r9RMQZ/HaLqukLShmnaqrtdeWX9o8d+ejKk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=eKvDgxBvPopF28GuSP8ogKQW6oYT1l5WB8J0esNDq8A=; b=UUuz4hG10I5lxjYkuS/2MYD/f2
 rbqkDbUIro+Ced62vvDErui3iQuxIHY03IjkB7rHKTrl9UeauJHz1Lucdoj4HvrLLc5fvM7p7FLpO
 VoS7Lkf+idJWYaJA4esCUKyzIUL2PHy2FxkrlLPO0M9wDs4A1hli67eSNSsrXKnpw+jA=;
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYOuE-000000001WX-0VE8 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 14:32:33 +0000
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so92402805e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 06:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796135543; x=1796740343; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=eKvDgxBvPopF28GuSP8ogKQW6oYT1l5WB8J0esNDq8A=;
 b=XtlkgKY7hP7abXijuwp2tWj/T6214lP0EjuzNN2t7hx4laNo/4lqy1PmHG/PfKJNrX
 nJnXV1DjN1VCre7Dv7eqoF+/tBF+NQbGwYeB0eM5PPZMLmy7b6mNn4cgD0yxAOIMggJd
 1LZ1ntn8hL1iKU7nKmXvygWq5/vQsD3pRhtNlqyDKFeMfX79Z5Mg7GLjVd2Dl/REPjNW
 1oZvNB8LMx0ggPkWjk6PJjz3V79G0KKY1PYatG2yixe0RHRSbfKzjPm+ONK5gN/d3Vgt
 Q9sYjysJI0WZKcboQt53pOVy/Sq8Qt2Uz/pUXN8sSK0KJPynmvjHOinm/j8SyJ5OJMDY
 UEOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135543; x=1796740343;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=eKvDgxBvPopF28GuSP8ogKQW6oYT1l5WB8J0esNDq8A=;
 b=AoxyiTltGadYZ0NJjNjAYKx3sVzEWkOD/AF1JYCLAleqNOybaTzNdXZtaF+6yGW0dn
 MrKmTx8XuY2DfeQ0A0UmvBcmYnfjj6oW0MLn9cirg0Q49QKp6c0a6G/5gjnBHA4eKiMd
 w9EnY/yjB3zUSvjeuYfm0gS8pEH1XkB/EY+utIyUhLlRzYQefjlKpxNllqrGxpK+8qfY
 W5ezB9QSaU/Ju6uWeONMwjr62TfPnAOExGH1H9cItvv4OADfc9/mzNMXlIPQdNEGdgtQ
 PJjtJstC0QXJ5sHaToQxbCf/+nS69edY3Hw6Lf4WqEbIGW8/CrfDjFJH5XEcO6npv0BK
 ZSxg==
X-Forwarded-Encrypted: i=1;
 AL+hErHT+JY7VYcC6uWI86n3z2lYEjpc87Kb92eF/zMCqNfyOWuIj/2CufGs8fzr67cr1A9zTeWh9AIqHLKiGoSA@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9S81J8L68aSV6LeYzBlA3v6AjqIGS9txV1RHgwsSOT31fhgmsb
 SYvUs2FXDyISAdzJoQ3/bNixufuBnz130eqb1cyQ+U2WtjA6fWvfrIzU5AY88XU0wHaLuANECub
 lY4AULy6NclCfm/kvKtUDzyk2SHwnE9t7P91auH4nW+Wxyz4wO63NQTdR3v8ln7hf0Spk
X-Gm-Gg: AZFdTZfE+uC7IntQwbnUQmNb4LiByOaoZELNrQTxQhjI49E0Rf8x/U9g1nGhnTvuD7l
 yAuiPa1FZE+RTczy9m2IcwiDO05CAQd8H7rEYv/S0CbCjn6jwW8lGfu2eTDJ0aGh6Y89+QaCpn1
 mcRtuYvoTmLouLGzjWB/n51eG5uz9v+qRMxDrsCIDY85mMOpASzKIWTDe+NIjhXpdQIfUq1UJ99
 G+Kpi3bLG3LPanAw4yjYbl3r0iaBes0WHTYH2KnufkOI3XZL8owqcEKLZy/sdpaZxrnUAJ0lJTQ
 OIR3k5SGjfa3i7fIGqQ5RLvaYGZ6MW4ZHu43T8JGl2UzWY0EUmNiIB1jhVdCZQw9q2C5UUGjpWy
 lczb7tuyDpmyLjkz64Ss84mVb2La5HxvXOR5ylru9TQsrzHFpxnZkPBB9mYukCIGoJJ6K/FMFhc
 P6ZXsLtmN2htNNCm/7sUvLD2VMBWJ414oZk4gCdWsNzkj7DL7afZh4pE48hFl1se1HVE8/GhBhS
 77e6Tmk24lujz3NANUoznnjWN+0/juyjwPcNR5zjbQzPM9CHUtl5XW9Z8F1p6MS3q9QpfjbePIO
 IgJ5s9MfB6aVcDZJwbXZ0mxC8I3BX1ZkDuooNwgh6o61r+he7lPsOeLWYm+ociO2hm145hIOt/O
 SGLjNQEZwbXAiYdrd+UWgKMUzDlzRvzJZNZt0dlT9pDb4lc0w21vmavZbfMWwSJBG05EL9hKBVR
 16jA+kQoN0H1cYLQ==
X-Received: by 2002:a05:600c:5246:b0:4bb:6de4:2f7c with SMTP id
 5b1f17b1804b1-4bb8881c5bdmr753566225e9.20.1796135543278; 
 Tue, 01 Dec 2026 06:32:23 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb9067a0e6sm547030365e9.4.2026.12.01.06.32.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:32:22 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 14:32:22 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7
X-Gerrit-Change-Number: 2370
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2370?usp=email>
X-Gerrit-Commit: 0cba796f43a736480276e9b4b2f3a7a2e807a0aa
In-Reply-To: <gerrit.1795976493000.I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7@gerrit.openvpn.net>
References: <gerrit.1795976493000.I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTc2NDkzMDAwLkk3ZTg1NDQyYzZkNzMwOWI5MGUxOGEwY2VkN2FlNzA5YjI2YzZkZmM3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1b15d3365d7d1dc1a42e9c3a407bf3be51de629b-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYOuE-000000001WX-0VE8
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============1725835202960897887=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1725835202960897887==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="wbDRvfq0S/8="; charset=UTF-8

--wbDRvfq0S/8=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2370?usp=3Demail )

Change subject: tapctl: use delete_device()=
 to remove a half-created adapter
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E

tapctl: use delete_device() to remove a half-created=
 adapter

tap_create_adapter() open-coded delete_device() on its cleanup pa=
th=2E

Change-Id: I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7
Signed-off-by: =
Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Frank Lichtenheld <frank@=
lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
370
Message-Id: <20261130221627=2E27132-1-gert@greenie=2Emuc=2Ede>
URL: htt=
ps://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42=
291=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/=
tapctl/tap=2Ec
1 file changed, 1 insertion(+), 30 deletions(-)




diff --g=
it a/src/tapctl/tap=2Ec b/src/tapctl/tap=2Ec
index 76ec569=2E=2E672bd2d 100=
644
--- a/src/tapctl/tap=2Ec
+++ b/src/tapctl/tap=2Ec
@@ -755,36 +755,7 @@
=
     if (dwResult !=3D ERROR_SUCCESS)
     {
         /* The adapter was in=
stalled=2E But, the adapter ID was unobtainable=2E Clean-up=2E */
-        =
SP_REMOVEDEVICE_PARAMS removedevice_params =3D {
-            =2EClassInsta=
llHeader =3D {
-                =2EcbSize =3D sizeof(SP_CLASSINSTALL_HEADER=
),
-                =2EInstallFunction =3D DIF_REMOVE,
-            },
-   =
         =2EScope =3D DI_REMOVEDEVICE_GLOBAL,
-            =2EHwProfile =3D=
 0,
-        };
-
-        /* Set class installer parameters for DIF_REMOVE=
=2E */
-        if (SetupDiSetClassInstallParams(hDevInfoList, &devinfo_dat=
a,
-                                         &removedevice_params=2EClassIn=
stallHeader,
-                                         sizeof(SP_REMOVEDEVI=
CE_PARAMS)))
-        {
-            /* Call appropriate class installer=2E=
 */
-            if (SetupDiCallClassInstaller(DIF_REMOVE, hDevInfoList, &d=
evinfo_data))
-            {
-                /* Check if a system reboot i=
s required=2E */
-                check_reboot(hDevInfoList, &devinfo_data,=
 pbRebootRequired);
-            }
-            else
-            {
-      =
          msg(M_NONFATAL | M_ERRNO, "%s: SetupDiCallClassInstaller(DIF_REMO=
VE) failed",
-                    __FUNCTION__);
-            }
-        }
=
-        else
-        {
-            msg(M_NONFATAL | M_ERRNO, "%s: SetupD=
iSetClassInstallParams failed", __FUNCTION__);
-        }
+        delete_d=
evice(hDevInfoList, &devinfo_data, pbRebootRequired);
     }
 
 cleanup_hDe=
vInfoList:

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
370?usp=3Demail
To unsubscribe, or for help writing mail filters, visit htt=
ps://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merge=
d
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I7e85442c=
6d7309b90e18a0ced7ae709b26c6dfc7
Gerrit-Change-Number: 2370
Gerrit-PatchSet=
: 2
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Revie=
wer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Licht=
enheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@li=
sts=2Esourceforge=2Enet>

--wbDRvfq0S/8=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2370?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">tapctl: use delete_device() to rem=
ove a half-created adapter<br><br>tap_create_adapter() open-coded delete_de=
vice() on its cleanup path=2E<br><br>Change-Id: I7e85442c6d7309b90e18a0ced7=
ae709b26c6dfc7<br>Signed-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&=
gt;<br>Acked-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerri=
t URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2370<br>Message-Id: &lt;2=
0261130221627=2E27132-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Em=
ail-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42291=2Ehtml<b=
r>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M s=
rc/tapctl/tap=2Ec<br>1 file changed, 1 insertion(+), 30 deletions(-)<br><br=
></pre>
<pre style=3D"font-family: monospace,monospace; white-space: pre-wr=
ap;"><span>diff --git a/src/tapctl/tap=2Ec b/src/tapctl/tap=2Ec</span><br><=
span>index 76ec569=2E=2E672bd2d 100644</span><br><span>--- a/src/tapctl/tap=
=2Ec</span><br><span>+++ b/src/tapctl/tap=2Ec</span><br><span>@@ -755,36 +7=
55,7 @@</span><br><span>     if (dwResult !=3D ERROR_SUCCESS)</span><br><sp=
an>     {</span><br><span>         /* The adapter was installed=2E But, the=
 adapter ID was unobtainable=2E Clean-up=2E */</span><br><span style=3D"col=
or: hsl(0, 100%, 40%);">-        SP_REMOVEDEVICE_PARAMS removedevice_params=
 =3D {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            =2E=
ClassInstallHeader =3D {</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-                =2EcbSize =3D sizeof(SP_CLASSINSTALL_HEADER),</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-                =2EInstallFuncti=
on =3D DIF_REMOVE,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
         },</span><br><span style=3D"color: hsl(0, 100%, 40%);">-          =
  =2EScope =3D DI_REMOVEDEVICE_GLOBAL,</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-            =2EHwProfile =3D 0,</span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-        };</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
   /* Set class installer parameters for DIF_REMOVE=2E */</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-        if (SetupDiSetClassInstallParam=
s(hDevInfoList, &amp;devinfo_data,</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-                                         &amp;removedevice_par=
ams=2EClassInstallHeader,</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-                                         sizeof(SP_REMOVEDEVICE_PARAMS)=
))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br=
><span style=3D"color: hsl(0, 100%, 40%);">-            /* Call appropriate=
 class installer=2E */</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-            if (SetupDiCallClassInstaller(DIF_REMOVE, hDevInfoList, &amp;d=
evinfo_data))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                =
/* Check if a system reboot is required=2E */</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-                check_reboot(hDevInfoList, &amp;dev=
info_data, pbRebootRequired);</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-            }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
            else</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
       {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-             =
   msg(M_NONFATAL | M_ERRNO, &quot;%s: SetupDiCallClassInstaller(DIF_REMOVE=
) failed&quot;,</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
              __FUNCTION__);</span><br><span style=3D"color: hsl(0, 100%, 4=
0%);">-            }</span><br><span style=3D"color: hsl(0, 100%, 40%);">- =
       }</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        else<=
/span><br><span style=3D"color: hsl(0, 100%, 40%);">-        {</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-            msg(M_NONFATAL | M_ERR=
NO, &quot;%s: SetupDiSetClassInstallParams failed&quot;, __FUNCTION__);</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        }</span><br><span=
 style=3D"color: hsl(120, 100%, 40%);">+        delete_device(hDevInfoList,=
 &amp;devinfo_data, pbRebootRequired);</span><br><span>     }</span><br><sp=
an> </span><br><span> cleanup_hDevInfoList:</span><br></pre><p>To view, vis=
it <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2370?usp=3Demail">=
change 2370</a>=2E To unsubscribe, or for help writing mail filters, visit =
<a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a=
>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div i=
temscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><l=
ink itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/237=
0?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></di=
v>

<div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div sty=
le=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:n=
one"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Chan=
ge-Id: I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7 </div>
<div style=3D"displ=
ay:none"> Gerrit-Change-Number: 2370 </div>
<div style=3D"display:none"> Ge=
rrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83z=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>=

<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@=
lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvp=
n-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></ht=
ml>
--wbDRvfq0S/8=--


--===============1725835202960897887==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1725835202960897887==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1725835202960897887==--

