Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12442606A31F
	for <openvpn-devel@archiver.kernel.org>; Sun,  6 Dec 2026 18:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=G/0fvu9y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CBUWGxi6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=QKYtUydB;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=Uio7Mdet
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xPx8jjcS603TO+Eb4trv6BsJCQ+NtpuNSKwqrAsaV+c=; b=G/0fvu9y7Z4jXQUV1/XG4t71uO
	VnJBrB2XnCLnqTd+MQk++fEHRZO5fkPFDUn8BBkRKUYi3upvlAO36ur9aEJHk1SejcglzT3vt/l5M
	GNVAHJ2yy5eJFAZv7YZs5OadQBd1UAWOPabe8ARlJbB0DxA9x4ryR5YI4trBmqqUe1eI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaH4G-000000008IQ-38Iq;
	Sun, 06 Dec 2026 18:34:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaH4F-000000008IC-21iq
 for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 18:34:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Cfw95dpqP+VEdVM62gz4dGgnqrhhZrKMOPBA7cAtxdU=; b=CBUWGxi60O7Jyx2iHy6oJPyGhb
 KKYuTn5GBlQEzhlF1mYdnP9JuOOmas7mhiKkpwbgM8s2+N03OTu+fClbG4cKihyBbj2l13xDhU37B
 XQwVOrvrNAafsKHVkLNO3vBOy85QkvibRA25rF4rwuFnCHJC5r/AFoBaYuY8i1qFF3Fs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Cfw95dpqP+VEdVM62gz4dGgnqrhhZrKMOPBA7cAtxdU=; b=QKYtUydBiyB2EI5IRJccXFir9c
 xrqs9klTAUopXyOUlhEgfaK6qZWbiinM0/wiQa/h7pZTXf+zLnI60mhqeqYxTl5vZmjvGMvMgegzK
 o8A2gV51qhob5I1t3JB9JqhRbfQu7zWuBOi+HbxR9ZtHkoSaEWFpuDTt6zYmfX1N0upU=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaH4E-000000003wQ-2MxE for openvpn-devel@lists.sourceforge.net;
 Sun, 06 Dec 2026 18:34:35 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb9d8e8e90so27051515e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 06 Dec 2026 10:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796582068; x=1797186868; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Cfw95dpqP+VEdVM62gz4dGgnqrhhZrKMOPBA7cAtxdU=;
 b=Uio7MdetVR4fszoJUeFMM7zOdpw8cz/BEV8ILdCncvChGlkif7YZYtu2NRqRquv6Di
 q7ocWunzC+Wt6neuz2wVS2j2YNcMbcaJFAoBZj14dIykGsk/bLiizCR9NdyI0XX8T7c4
 67BEDTtDs2T091+1CeP5KQP1XTr+Dvzfyk7T0DVQ4nvxuYC4UkgA09FIPSeDZbjjHln2
 970eA1UvsqChDrvb0RfyRj5p65n16i/L1QH+o7BI1b3Ubu5BV8C8okyEhRNb2VLtWcu3
 ODUx3eNgzvuMvYZ4gzCHxSfXsrWTlThUYn3DrrS+1ET3uraN0xJ/3C0kOuv0FEX7lVbS
 pIYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796582068; x=1797186868;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Cfw95dpqP+VEdVM62gz4dGgnqrhhZrKMOPBA7cAtxdU=;
 b=s7f2/1U84jQ1kGWvhYudb/hFwSyl97xYkGlXT7jKo25PXx4U6LF/KDknFRcCK6cie0
 na9QwnJwp3RDSxdbVMQEUzbFF5KWN2I2eGQW/DAgjClf4LzVKIqs0I+990KY1ZynZZV2
 OkRq56ABymyxVDxlQsQgcSc9yNo29XiY46FgUZm+LBj/NTNJ7kfBmGzuhQyI3WPSjkfQ
 uMrCti98cscHgYL+vwLQa4QUNKDSdoiZutM0KFjSAr7QROumtJFseYpZYvYJpwzmD6aN
 Kx5DLA27SU8ARUreDFcjdpQVP/0t1CTXbJDJOtEdMvSbTFWqtvh4v3jsMODDJ+sFuTLR
 cOXw==
X-Forwarded-Encrypted: i=1;
 AL+hErHd4gwC/HZvBzJ9RP+Pj3uELMMwHr6YpJ107McHL0nGFGuaWHJ4TLhZZGsn0qW50q8CSPdkW7fGL8Ek7zhd@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+3ZKfoYDiUzRLA+yTbIIpuVWcvMqpfsH2C/psQOhxWcjSzXZaa
 do+b6c1v3lHrpsWuT2DClUTseHq0ATyFKuCP6qzEAOi/weP6qqtd/4QAC8d1X6A0ENcCoCmw7q6
 pyi5vTZZHf7voowHfJR1vumDJmJY/EGlpB9BepOUZBwv1MkB5IkKuOarGSltxSyGQrqEu
X-Gm-Gg: AZFdTZd8EE4mmf79YQEw5UR/q0WxHMHmPmeCuBQulI8nyJP8k6s4XoVx68Y0vlYZxH+
 V303FZM06q/O+DroHL3N6ZeJqu+eqih+ObhFJnhqquB+ZCDp34NKr4R2b74+IKVbvA7Pi7NiHK/
 nHiu7HIs6s1l4V4N2b7OIZ/A/E9U4NcuZpbpZsPD82x4zQA3sD69wXqe0XV3vxCgTT4zU4Ji8TG
 nPMavWRJMz1PYwm3TX7kap+eQ3NgGyJl1kpov4VDPD+vb/zAHE/EtPVDVXsotN1gM7wPJeGiNjW
 Iu3HdJC01smIym0ogsUGmtOww8M/ehG7PMXC/PZDe3TiaFlpkN69XFEig2GIPfymbxv75SU90BF
 me3Bj77ZajDBn6eTvYZ19Wt+VE55kvVxXW5gaGlI2ADr9q4IXwzPXhEqifEAJQUCKClx47sakR7
 oXAAlXRXisGSFFPC1tgsQairvo3DU1eTLIvjDq1fWBKkYCU0Lf82u0mHFPFEbAJvsw+IPuYaZJB
 wWo1NrNwKq6SmEyVx6Y3F0UFZCnUnqyk05JHLKDBCnXYP47HHLRViusSWaa8ylsZ9xFrVAw1DQw
 Ux+HyiSxxR5rIs6nGnIqmGKqytmTGg28Mpp0LxpWaKTaheFz9d4Jt9tcsOYwgiQp1m3bCVnb+Ip
 WiVuvS+biRq8NiY0oYyDIhN6X2oEk2wTHwT0qVV6Uh1APe8cYFrtGpTQE7f6czhMGtUh8ED1Y/c
 rkXNwSXZiMGnaEKTQ=
X-Received: by 2002:a05:600c:4504:b0:4bb:60bd:53b2 with SMTP id
 5b1f17b1804b1-4bbeb84cce6mr167385175e9.6.1796582067759; 
 Sun, 06 Dec 2026 10:34:27 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2d6aa8sm184154955e9.15.2026.12.06.10.34.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 10:34:27 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 6 Dec 2026 18:34:27 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I9b0ea680539846b287d5a5b77f981437f7dc7835
X-Gerrit-Change-Number: 2374
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2374?usp=email>
X-Gerrit-Commit: f3d1564d17ecab73ed01ed076704915d275f29be
In-Reply-To: <gerrit.1796040564000.I9b0ea680539846b287d5a5b77f981437f7dc7835@gerrit.openvpn.net>
References: <gerrit.1796040564000.I9b0ea680539846b287d5a5b77f981437f7dc7835@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2MDQwNTY0MDAwLkk5YjBlYTY4MDUzOTg0NmIyODdkNWE1Yjc3Zjk4MTQzN2Y3ZGM3ODM1QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b1ea7aba6a028dadb8c42a21ec0c5068fe2b15ec-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaH4E-000000003wQ-2MxE
Subject: [Openvpn-devel] [S] Change in openvpn[master]: auth-pam: keep the
 text after the last match in searchandreplace()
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
Content-Type: multipart/mixed; boundary="===============2217940183261149285=="
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2217940183261149285==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="/2AwZ6lN+2M="; charset=UTF-8

--/2AwZ6lN+2M=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2374?usp=3Demail )

Change subject: auth-pam: keep the text aft=
er the last match in searchandreplace()
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E

auth-pam: keep the text after the last match i=
n searchandreplace()

The text following the last occurrence of the search =
string was never
copied, so a name/value like "USERNAME@example=2Ecom" was =
answered with
the bare username=2E

Copy the rest of the string after the l=
oop and add a test for it=2E

Change-Id: I9b0ea680539846b287d5a5b77f981437f=
7dc7835
Signed-off-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Fr=
ank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit URL: https://gerrit=2Eopen=
vpn=2Enet/c/openvpn/+/2374
Message-Id: <20261130172552=2E29874-1-gert@green=
ie=2Emuc=2Ede>
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2E=
sourceforge=2Enet/msg42230=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=
=2Emuc=2Ede>
---
M src/plugins/auth-pam/utils=2Ec
M tests/unit_tests/plugin=
s/auth-pam/test_search_and_replace=2Ec
2 files changed, 13 insertions(+), 0=
 deletions(-)




diff --git a/src/plugins/auth-pam/utils=2Ec b/src/plugins=
/auth-pam/utils=2Ec
index 01cc4de=2E=2E22c4eea 100644
--- a/src/plugins/aut=
h-pam/utils=2Ec
+++ b/src/plugins/auth-pam/utils=2Ec
@@ -88,6 +88,7 @@
    =
     searching =3D scratch + searchforlen;
         scratch =3D strstr(sear=
ching, searchfor);
     }
+    memcpy(target, searching, strlen(searching))=
;
     return strdup(temp);
 }
 
diff --git a/tests/unit_tests/plugins/auth=
-pam/test_search_and_replace=2Ec b/tests/unit_tests/plugins/auth-pam/test_s=
earch_and_replace=2Ec
index 89f0642=2E=2Ecee8ebc 100644
--- a/tests/unit_te=
sts/plugins/auth-pam/test_search_and_replace=2Ec
+++ b/tests/unit_tests/plu=
gins/auth-pam/test_search_and_replace=2Ec
@@ -64,6 +64,17 @@
 }
 
 static v=
oid
+replace_with_trailing_text__trailing_text_is_kept(void **state)
+{
+  =
  char *replaced =3D searchandreplace("aXbXcd", "X", "YY");
+
+    assert_n=
on_null(replaced);
+    assert_string_equal("aYYbYYcd", replaced);
+
+    f=
ree(replaced);
+}
+
+static void
 pattern_not_found__returns_original(void =
**state)
 {
     char *replaced =3D searchandreplace("abc", "X", "Y");
@@ -=
84,6 +95,7 @@
         cmocka_unit_test(replace_single_char__one_time__matc=
h_is_replaced),
         cmocka_unit_test(replace_single_char__multiple_tim=
es__match_all_matches_are_replaced),
         cmocka_unit_test(replace_long=
er_text__multiple_times__match_all_matches_are_replaced),
+        cmocka_u=
nit_test(replace_with_trailing_text__trailing_text_is_kept),
         cmock=
a_unit_test(pattern_not_found__returns_original),
     };
 

-- 
To view, v=
isit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2374?usp=3Demail
To unsubsc=
ribe, or for help writing mail filters, visit https://gerrit=2Eopenvpn=2Ene=
t/settings?usp=3Demail

Gerrit-MessageType: merged
Gerrit-Project: openvpn
=
Gerrit-Branch: master
Gerrit-Change-Id: I9b0ea680539846b287d5a5b77f981437f7=
dc7835
Gerrit-Change-Number: 2374
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83z=
van Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-op=
envpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@lichtenheld=
=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--/2AwZ6lN+2M=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2374?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">auth-pam: keep the text after the =
last match in searchandreplace()<br><br>The text following the last occurre=
nce of the search string was never<br>copied, so a name/value like &quot;US=
ERNAME@example=2Ecom&quot; was answered with<br>the bare username=2E<br><br=
>Copy the rest of the string after the loop and add a test for it=2E<br><br=
>Change-Id: I9b0ea680539846b287d5a5b77f981437f7dc7835<br>Signed-off-by: Raz=
van Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Frank Lichtenheld &=
lt;frank@lichtenheld=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2374<br>Message-Id: &lt;20261130172552=2E29874-1-gert@greenie=
=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-devel@list=
s=2Esourceforge=2Enet/msg42230=2Ehtml<br>Signed-off-by: Gert Doering &lt;ge=
rt@greenie=2Emuc=2Ede&gt;<br>---<br>M src/plugins/auth-pam/utils=2Ec<br>M t=
ests/unit_tests/plugins/auth-pam/test_search_and_replace=2Ec<br>2 files cha=
nged, 13 insertions(+), 0 deletions(-)<br><br></pre>
<pre style=3D"font-fam=
ily: monospace,monospace; white-space: pre-wrap;"><span>diff --git a/src/pl=
ugins/auth-pam/utils=2Ec b/src/plugins/auth-pam/utils=2Ec</span><br><span>i=
ndex 01cc4de=2E=2E22c4eea 100644</span><br><span>--- a/src/plugins/auth-pam=
/utils=2Ec</span><br><span>+++ b/src/plugins/auth-pam/utils=2Ec</span><br><=
span>@@ -88,6 +88,7 @@</span><br><span>         searching =3D scratch + sea=
rchforlen;</span><br><span>         scratch =3D strstr(searching, searchfor=
);</span><br><span>     }</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+    memcpy(target, searching, strlen(searching));</span><br><span>   =
  return strdup(temp);</span><br><span> }</span><br><span> </span><br><span=
>diff --git a/tests/unit_tests/plugins/auth-pam/test_search_and_replace=2Ec=
 b/tests/unit_tests/plugins/auth-pam/test_search_and_replace=2Ec</span><br>=
<span>index 89f0642=2E=2Ecee8ebc 100644</span><br><span>--- a/tests/unit_te=
sts/plugins/auth-pam/test_search_and_replace=2Ec</span><br><span>+++ b/test=
s/unit_tests/plugins/auth-pam/test_search_and_replace=2Ec</span><br><span>@=
@ -64,6 +64,17 @@</span><br><span> }</span><br><span> </span><br><span> sta=
tic void</span><br><span style=3D"color: hsl(120, 100%, 40%);">+replace_wit=
h_trailing_text__trailing_text_is_kept(void **state)</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+{</span><br><span style=3D"color: hsl(120=
, 100%, 40%);">+    char *replaced =3D searchandreplace(&quot;aXbXcd&quot;,=
 &quot;X&quot;, &quot;YY&quot;);</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    as=
sert_non_null(replaced);</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+    assert_string_equal(&quot;aYYbYYcd&quot;, replaced);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+    free(replaced);</span><br><span style=3D"color: =
hsl(120, 100%, 40%);">+}</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+</span><br><span style=3D"color: hsl(120, 100%, 40%);">+static void</s=
pan><br><span> pattern_not_found__returns_original(void **state)</span><br>=
<span> {</span><br><span>     char *replaced =3D searchandreplace(&quot;abc=
&quot;, &quot;X&quot;, &quot;Y&quot;);</span><br><span>@@ -84,6 +95,7 @@</s=
pan><br><span>         cmocka_unit_test(replace_single_char__one_time__matc=
h_is_replaced),</span><br><span>         cmocka_unit_test(replace_single_ch=
ar__multiple_times__match_all_matches_are_replaced),</span><br><span>      =
   cmocka_unit_test(replace_longer_text__multiple_times__match_all_matches_=
are_replaced),</span><br><span style=3D"color: hsl(120, 100%, 40%);">+     =
   cmocka_unit_test(replace_with_trailing_text__trailing_text_is_kept),</sp=
an><br><span>         cmocka_unit_test(pattern_not_found__returns_original)=
,</span><br><span>     };</span><br></pre><p>To view, visit <a href=3D"http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2374?usp=3Demail">change 2374</a>=2E=
 To unsubscribe, or for help writing mail filters, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div items=
cope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=
=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"u=
rl" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2374?usp=3Demail"/><=
meta itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D=
"display:none"> Gerrit-MessageType: merged </div>
<div style=3D"display:non=
e"> Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Bran=
ch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I9b0ea6805=
39846b287d5a5b77f981437f7dc7835 </div>
<div style=3D"display:none"> Gerrit-=
Change-Number: 2374 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 =
</div>
<div style=3D"display:none"> Gerrit-Owner: R=C4=83zvan Cojocaru &lt;=
razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Review=
er: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openv=
pn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--/2AwZ6lN+2M=--


--===============2217940183261149285==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2217940183261149285==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2217940183261149285==--

