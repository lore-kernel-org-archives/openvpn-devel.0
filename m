Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CC1606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 18:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Iafdws71;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=QoHFl6qF;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=baiMjIqm;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=LDm4+mrX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	List-Unsubscribe-Post:List-Owner;
	bh=1NdUQ+CwaSCjRjwjEfyuvjuZHAzsO4svz38C9YVNUik=; b=Iafdws71NN78pH0J2VSv4bvaQf
	HjjBcqo5UK4+pMdsQEEhCp1i3bGuOiT194kiSFoJwGQIM8mdFGG7LnXuQfR41BsxhuduAV+avxL5F
	jSX9dbL/n2MkC5Lon501WfW4rn8jez5VlZ+1gtQbTYTHiSTya8MveBKkPJUF5QnIfeJE=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXjWy-000000002CG-2R1q;
	Sun, 29 Nov 2026 18:21:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXjWx-0000000024v-1nhV
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 18:21:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:
 From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
 Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1ZdDEOiKP7SOfPkeMYKss11e68bdQk2YjArCxxH9lcA=; b=QoHFl6qFgmhb+7uu/mwc8wyVRH
 UkZ/fCSEHONHPjsfnR/ZjNuaEo4Bt0zc0bwCOaC4FGcjwXAQDMK4JhvbMGUb8FdrOzLN+Jfwm3Vhe
 05DUU/yzRBz0fClFKzGrqWEcHQTIQX7L4nng45/6LBsWuQ3dZ0mFFVTuDOeEw0Iuh0cM=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:List-Unsubscribe:List-Id:Cc:To:Date:From:Sender:Content-ID
 :Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:
 Resent-Cc:Resent-Message-ID:In-Reply-To:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1ZdDEOiKP7SOfPkeMYKss11e68bdQk2YjArCxxH9lcA=; b=baiMjIqmHjwXiiNxBE+qieTfJr
 FzpwTE6vPj2M3/sjXxYv7RzQ0CvEloSPZ/jOpJlO1aUiF7JhtvqLKBuvsEibI86B/2TC/m8qtxF+D
 fkDE1sizVvH9HuuRNqapbSdMq+rqKhsYY8qg6u0tHxr0YnijpVS8ny1lApSTbP0lvp4k=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXjWw-000000005Ki-1IEF for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 18:21:43 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso74194245e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 10:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795976496; x=1796581296; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1ZdDEOiKP7SOfPkeMYKss11e68bdQk2YjArCxxH9lcA=;
 b=LDm4+mrXRcRQ+q1x9ZzM/6F/oYa5qdyF+FXuHgFpXbrfXF+/zx+C6PhKYyCk38r6Sg
 As/kDq57ejBxvy8jZakYTSuRR0XH43gDZ0S+lF5WzIUFrUzzKb8QIwsEDM7i+OU72sEW
 Vbcvb2YVHL5WFp4P85zMgHqhcAhrE3TOofLKxCWwEYa3gQHerySuZyJaYnRU+UbO0Ytc
 AxP3HZ239izSjuw7nWmpr0+epGmZMZaxT14edRes95HqOSQfEQ7hjGeIA8XcwOwDa68F
 fWVzmrmulM6Wv0K7OGMAg4B6Ppo68DdiI8pKVXg21N7rhXzWGZprQfhEaBZRaISPNGcY
 Vevw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795976496; x=1796581296;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:list-unsubscribe:list-id:auto-submitted:cc
 :to:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1ZdDEOiKP7SOfPkeMYKss11e68bdQk2YjArCxxH9lcA=;
 b=q6LSwW1y0OrUa2JFCxHDeF2uikq6Nnv52JvOakGh+Pc6w3Rah8lFelm1ZHYGH/x+SB
 hag+8bLwOMP3b3jpEAB2P6sLzfGN4rCNINeoG89te7FsZFWwlUap9rcTMVHk44iJWmJQ
 Ur9P2NnBw7/qsDieJA/zLczAWKuZCJ5+b8t6Qckojq8R/MOIYGOFSacJyyLGcskvRUZl
 qMrkBfqM+02iMKZVJQutALqiXzBBvrEHo84FwYeKjDCHuLD7Ek+dQDB4NcCyVTyQ150t
 tDAgw5HEllevft1PNXLF2l4xd9YMXpEdOAnWQMmvCO35HflhhfIr7II90L4t8zjcAE0k
 elqA==
X-Gm-Message-State: APuU4Z8kf9aoKuxS87Gq1JXdXuquVZgav065IOxXkbuXwHojigJ+f5ob
 X1dArSZMBcG4wzoXDrpjeGYqCAZ7CIo7rMgJ8YJPdzmUCCsiBaLBvZvqn+h6KmEmPV5XLhqurbY
 pngAJtxXRmOz74gsmGQyCBgOKW2RPlI+vnir01Q/HwQdQXIVK8OPzNeegP8Ors3DoLMBb5GnmIh
 WNtZsEDQ==
X-Gm-Gg: AZFdTZe3PuhEyUdYMLQ1FkHhzzHNtEyotObzZxygx+hTuaimU4aF9vFDA9sFH8a852N
 cpHpEOqGrRB8LcsAleCr/O/sE+AJYV0Odh1tFkzhYsDqipTCqSm9gLY4InOVheuAHMMM7vyIT0i
 ddf+6iMEpjBhgIhvbfozzyeBRfJj9v4Uiwe2dBYc6R2SpcsHVuUj4R9eA/ECGkKebSNH7SEfCUZ
 GGFkidFy/mgaaIzqAnWSDGJpXegJzBzV3DLG3HRy7tqNuaBbf+1p6fEqLSdpzYqdTfc9hV+AHbe
 ADS+6qejY4InPSNnyEJ5OpC8L5KAMytOzknw0t829Yig8p7OcizIkYhGeibRPyW7PFu5KEF/Pkq
 OU5blnVqKlYyWbagehG6enb8zM3MYQYCA1EBEpiong5UqWu8orTuP70rfFlV4QqqgMUgMpVfNFW
 bmYfUL6MJBlkLGNg33STe3lCEoTHbgKBYIAhB0MTlptFycdMGJybSSWs99Q+Xf5NLUuB9rUYetU
 DHR8DNwA7Jyvp7I3fD3NWXDvyWmXxHMXOe7v4eTL4HBOJ6n40qBXJI1g9pC8zWHuNUJivLmqDIO
 R0n+DoWp6qVkJvo0xpRvQEQNBGQv8GR8kz6g5M+aiwJHTq5jUR9/F9f51QeNfHr7QV+crqqt8m6
 /s4ru2EfcBELrnKWZgiaI4Lpo+mEsfwMHJvMto176338cyNNefRf0SHz8AHHYQnV9D1KlFpOsFc
 G1WyEOaKZgri2M9LKchJyDqemytvyt+Q0GconzfQ==
X-Received: by 2002:a05:600c:848a:b0:4a1:fbd2:f689 with SMTP id
 5b1f17b1804b1-4bb8880993amr591540435e9.7.1795976495587; 
 Sun, 29 Nov 2026 10:21:35 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b2437sm1202734415e9.13.2026.11.29.10.21.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 10:21:35 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 18:21:35 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newchange
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7
X-Gerrit-Change-Number: 2370
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2370?usp=email>
X-Gerrit-Commit: 5c9c50999910bc2ab0dbbeb60868b6df3edc8178
References: <gerrit.1795976493000.I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk1OTc2NDkzMDAwLkk3ZTg1NDQyYzZkNzMwOWI5MGUxOGEwY2VkN2FlNzA5YjI2YzZkZmM3QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <f5d89811fbe167ba416339664e4e68874e276c80-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXjWw-000000005Ki-1IEF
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
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============5273204362733836723=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5273204362733836723==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="XCI7irDOqYw="; charset=UTF-8

--XCI7irDOqYw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe,
=

I'd like you to do a code review=2E
Please visit

    https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2370?usp=3Demail

to review the following change=2E
=


Change subject: tapctl: use delete_device() to remove a half-created adap=
ter
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

tapctl:=
 use delete_device() to remove a half-created adapter

tap_create_adapter()=
 open-coded delete_device() on its cleanup path=2E

Change-Id: I7e85442c6d7=
309b90e18a0ced7ae709b26c6dfc7
Signed-off-by: Razvan Cojocaru <razvanc@mailb=
ox=2Eorg>
---
M src/tapctl/tap=2Ec
1 file changed, 1 insertion(+), 30 delet=
ions(-)



  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/chang=
es/70/2370/1

diff --git a/src/tapctl/tap=2Ec b/src/tapctl/tap=2Ec
index a3=
d83e9=2E=2Effe7869 100644
--- a/src/tapctl/tap=2Ec
+++ b/src/tapctl/tap=2Ec=

@@ -769,36 +769,7 @@
     if (dwResult !=3D ERROR_SUCCESS)
     {
        =
 /* The adapter was installed=2E But, the adapter ID was unobtainable=2E Cl=
ean-up=2E */
-        SP_REMOVEDEVICE_PARAMS removedevice_params =3D {
-   =
         =2EClassInstallHeader =3D {
-                =2EcbSize =3D sizeof(=
SP_CLASSINSTALL_HEADER),
-                =2EInstallFunction =3D DIF_REMOVE=
,
-            },
-            =2EScope =3D DI_REMOVEDEVICE_GLOBAL,
-      =
      =2EHwProfile =3D 0,
-        };
-
-        /* Set class installer par=
ameters for DIF_REMOVE=2E */
-        if (SetupDiSetClassInstallParams(hDev=
InfoList, &devinfo_data,
-                                         &removed=
evice_params=2EClassInstallHeader,
-                                       =
  sizeof(SP_REMOVEDEVICE_PARAMS)))
-        {
-            /* Call appropri=
ate class installer=2E */
-            if (SetupDiCallClassInstaller(DIF_RE=
MOVE, hDevInfoList, &devinfo_data))
-            {
-                /* Chec=
k if a system reboot is required=2E */
-                check_reboot(hDevIn=
foList, &devinfo_data, pbRebootRequired);
-            }
-            else
=
-            {
-                msg(M_NONFATAL | M_ERRNO, "%s: SetupDiCallC=
lassInstaller(DIF_REMOVE) failed",
-                    __FUNCTION__);
-   =
         }
-        }
-        else
-        {
-            msg(M_NONFATAL =
| M_ERRNO, "%s: SetupDiSetClassInstallParams failed", __FUNCTION__);
-     =
   }
+        delete_device(hDevInfoList, &devinfo_data, pbRebootRequired);=

     }
 
 cleanup_hDevInfoList:

-- 
To view, visit https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2370?usp=3Demail
To unsubscribe, or for help writing m=
ail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Ger=
rit-MessageType: newchange
Gerrit-Project: openvpn
Gerrit-Branch: master
Ge=
rrit-Change-Id: I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7
Gerrit-Change-Num=
ber: 2370
Gerrit-PatchSet: 1
Gerrit-Owner: R=C4=83zvan Cojocaru <razvanc@ma=
ilbox=2Eorg>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Ger=
rit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>
Gerrit-Atte=
ntion: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>

--XCI7irDOqYw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>R=C4=83zvan Cojocaru would li=
ke Arne Schwabe to <strong>review</strong> this change=2E
</p><p><a href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2370?usp=3Demail">View Change</=
a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; whit=
e-space: pre-wrap;">tapctl: use delete_device() to remove a half-created ad=
apter<br><br>tap_create_adapter() open-coded delete_device() on its cleanup=
 path=2E<br><br>Change-Id: I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7<br>Sig=
ned-off-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>---<br>M src/t=
apctl/tap=2Ec<br>1 file changed, 1 insertion(+), 30 deletions(-)<br><br></p=
re><pre class=3D"blocks" style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/c=
hanges/70/2370/1</pre><pre style=3D"font-family: monospace,monospace; white=
-space: pre-wrap;"><span>diff --git a/src/tapctl/tap=2Ec b/src/tapctl/tap=
=2Ec</span><br><span>index a3d83e9=2E=2Effe7869 100644</span><br><span>--- =
a/src/tapctl/tap=2Ec</span><br><span>+++ b/src/tapctl/tap=2Ec</span><br><sp=
an>@@ -769,36 +769,7 @@</span><br><span>     if (dwResult !=3D ERROR_SUCCES=
S)</span><br><span>     {</span><br><span>         /* The adapter was insta=
lled=2E But, the adapter ID was unobtainable=2E Clean-up=2E */</span><br><s=
pan style=3D"color: hsl(0, 100%, 40%);">-        SP_REMOVEDEVICE_PARAMS rem=
ovedevice_params =3D {</span><br><span style=3D"color: hsl(0, 100%, 40%);">=
-            =2EClassInstallHeader =3D {</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-                =2EcbSize =3D sizeof(SP_CLASSINSTALL_HEA=
DER),</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                =
=2EInstallFunction =3D DIF_REMOVE,</span><br><span style=3D"color: hsl(0, 1=
00%, 40%);">-            },</span><br><span style=3D"color: hsl(0, 100%, 40=
%);">-            =2EScope =3D DI_REMOVEDEVICE_GLOBAL,</span><br><span styl=
e=3D"color: hsl(0, 100%, 40%);">-            =2EHwProfile =3D 0,</span><br>=
<span style=3D"color: hsl(0, 100%, 40%);">-        };</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-        /* Set class installer parameters for DIF_REMOVE=2E */</=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-        if (SetupDiSetC=
lassInstallParams(hDevInfoList, &amp;devinfo_data,</span><br><span style=3D=
"color: hsl(0, 100%, 40%);">-                                         &amp;=
removedevice_params=2EClassInstallHeader,</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-                                         sizeof(SP_REMO=
VEDEVICE_PARAMS)))</span><br><span style=3D"color: hsl(0, 100%, 40%);">-   =
     {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            /* =
Call appropriate class installer=2E */</span><br><span style=3D"color: hsl(=
0, 100%, 40%);">-            if (SetupDiCallClassInstaller(DIF_REMOVE, hDev=
InfoList, &amp;devinfo_data))</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-            {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-=
                /* Check if a system reboot is required=2E */</span><br><sp=
an style=3D"color: hsl(0, 100%, 40%);">-                check_reboot(hDevIn=
foList, &amp;devinfo_data, pbRebootRequired);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-            }</span><br><span style=3D"color: hsl(0=
, 100%, 40%);">-            else</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-            {</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-                msg(M_NONFATAL | M_ERRNO, &quot;%s: SetupDiCallClassInst=
aller(DIF_REMOVE) failed&quot;,</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-                    __FUNCTION__);</span><br><span style=3D"color=
: hsl(0, 100%, 40%);">-            }</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-        }</span><br><span style=3D"color: hsl(0, 100%, 40%);=
">-        else</span><br><span style=3D"color: hsl(0, 100%, 40%);">-      =
  {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-            msg(M_=
NONFATAL | M_ERRNO, &quot;%s: SetupDiSetClassInstallParams failed&quot;, __=
FUNCTION__);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-        }=
</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        delete_devi=
ce(hDevInfoList, &amp;devinfo_data, pbRebootRequired);</span><br><span>    =
 }</span><br><span> </span><br><span> cleanup_hDevInfoList:</span><br></pre=
><p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/23=
70?usp=3Demail">change 2370</a>=2E To unsubscribe, or for help writing mail=
 filters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Dem=
ail">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/Emai=
lMessage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eor=
g/ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet=
/c/openvpn/+/2370?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Cha=
nge"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: newcha=
nge </div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div=
 style=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display=
:none"> Gerrit-Change-Id: I7e85442c6d7309b90e18a0ced7ae709b26c6dfc7 </div>
=
<div style=3D"display:none"> Gerrit-Change-Number: 2370 </div>
<div style=
=3D"display:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> G=
errit-Owner: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc=
2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel=
 &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=3D"displ=
ay:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt;=
 </div>

</body></html>
--XCI7irDOqYw=--


--===============5273204362733836723==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5273204362733836723==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5273204362733836723==--

