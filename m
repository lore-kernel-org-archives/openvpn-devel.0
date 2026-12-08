Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8AD606A32D
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=JrtF8L/4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=MLf2LGLb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JUddvoY2;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=EojdkMeu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4PXeHKMz9LoyWo1D8FeBU54Np1ZTc2DFtJikZJBCDMA=; b=JrtF8L/49bBbcDMxMTKMIhX2b3
	chYOKjaVoZ0qGygMPAYl/JO59mniwy//Ehmu2UpgPTlLRL1uGCBQ//G1p2tZozdFa/ZmqkPmQBqs4
	aGXuJ0SSz5XZ34ON5cE7EMDWCtgLPgSAHWsNQJdGa2veeWCvgmory04kOeEaMrR/ORXA=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaxAe-000000003HC-0eXk;
	Tue, 08 Dec 2026 15:32:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaxAd-000000003H5-082S
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 15:31:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UZjyJmpiv5OgEYrRnEcRGHyzrOnUMX9N3Vh7DL7PiwY=; b=MLf2LGLb0rGoAewTV7bL7mIWJr
 vdCbau2rU5ZTFMlqU9rsaqxZ+cBAlM1KGESLsZjWataRuCeV+vEfGBIvyOBftY/9bZmEl70VhWSXM
 nudZa7spwEqaVoH/0sRMpVWfl2TxybDei2pCi6xTXf0VKoBOqViy75XZv1NzawDmKWH0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UZjyJmpiv5OgEYrRnEcRGHyzrOnUMX9N3Vh7DL7PiwY=; b=JUddvoY2STrPpPVzAGoXjs8RPw
 AZSyYsdUDtGPzwdAaA+dhj4moJKil5EhZmLAYa6q5LvJEftfHon93B5HVmFljHV/wMyWBkIfAW95g
 nwdfhWekd5gETkfEs+JP5Cj6lSIor8G/0g8zgEmOmDMmfK915uXUSxC14ns7auZ7ZUOc=;
Received: from mail-wr1-f54.google.com ([209.85.221.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaxAb-000000003YP-3drL for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 15:31:58 +0000
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso4767282f8f.0
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 07:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796743911; x=1797348711; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=UZjyJmpiv5OgEYrRnEcRGHyzrOnUMX9N3Vh7DL7PiwY=;
 b=EojdkMeuS3/I9FjO7yLrSNUlc5jZ+pCnNk61A4u8dTD67qMg6WDLPYJPVubhvCXkmV
 aPxaMNrVuumVQXM3h+HHkzRjQHGYd/tZKvc/RuC5XW/FeTaA63dNOq6pCFTAc5RPQckB
 1xRze8MFLzrJqwiNpTA50bWaKYeKNgwyFSppmyCPKq4F3VgtKHw0Ih2ulhb2J+X3ppsU
 p701mgD1I9zYeKZpyjIHZjrbBPK1lieXj5Kc6vx4HTX2c7CG+pgf3brPGb06a/rhQOYV
 I4YXqNTpqXH4+QxVCrT9JgWkhSmKTFOsRVW2g1DiIJ237ymZFg32g4a01VHpGvFre6X4
 +rRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796743911; x=1797348711;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UZjyJmpiv5OgEYrRnEcRGHyzrOnUMX9N3Vh7DL7PiwY=;
 b=Jvty/IjBBwgDo71paPZhgkSPKR+JKXChOtH0+A74oH4dLNDfU24dG8MGbNgaTk+3Qf
 1keqrFEqT7kbkpb/kVFX5ZaY0vXm86IhBXnJ+OEIUASafLrcudlcEfuafmivLQnQu7Cz
 vrO9g5iHlEBHzLbYl0aNnFDMljf95qHcvt7pTxuK+wHJh+kfMvZLe6R5ND0iChmApapv
 sH0CLFenWcIEV6IFGTR4dKVAsUMQA8t7JI4AL7D07l/O0Pzc9mKwu2HwZV28cMQgpz1L
 OPxDa9EsGWavtyqkhnn+M4MjGdsgA9yoBNuQDGMYJTgkQ8bg5qnlte3MmVJQJfd6dz9B
 1s7g==
X-Forwarded-Encrypted: i=1;
 AL+hErFlH0vKUVsRVLwH8uX7dvXE5MyND13Pyn9gR7L4m+MEBhFBMotJplpOANC/46Shjjhxm+IlYCfWZbohwyt2@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHUzayZG6dF/PmhpYZMvg9WJZXs6Ehu6fngHG446XiAhWGxyPJ2
 WsMs3d0mde6ctLeCDVXmxEYTEm27dscqtmZCXpgIBdkoB963vzt9xWozAq9OmRz1MsTBSQdWB7a
 CA+pCMn6uo8U3T5SKkiFQyL2keuxKsKTR32PvmQD/a+v5GfTMvQfVHS3HzI+ycFbBlDes
X-Gm-Gg: AZFdTZcXP4Xls+9v2gozq6h9+NVGw7U5yvdL+VgttVjcCpLBFb/FDz8J0aJYZ/w91U/
 vkzSoKMdvUaymrUFCn2T/jq1gca35SoD3k4eZIlCbYWZtBmP8NEabHNxO5Fv17allR1o7P8kC4i
 Gdakmjac5+Dxy/L6rhHurJW/deENm9rVk4Y2Opg82EtmFxuL+6zoR4goyZAiUnDqGzmcNAYVtEn
 H4Q+f7E+gBj4GYjI7zTdLWh2bvwfYETpc3Q3YcaDIVLJtWduGqHuXcHLYLPXEM39r0MIfVWiHvs
 d0Kcwig15od4ZGqO9cYgg4AI9+s4jHiqyj6tRiWcvkaR6qn7+1nXN6dlK2+03Wi2uEnwEAqF8mI
 TqsqWqVXBWUgEnDqbYaJGk693pINi7Bm3ZCj7VZ03Sue3W/vO37Hcy129wwRkmkjF+YXUr+HsoV
 tyrXZl1MlrH3uUOWfoJdQ3RcBGGQQojB0xoZD0Go6t9+Fxd/EhV18DyYha3by4MTriCOmDPlNDw
 isbDj3TsC61YuOQ3gOB5JjmGkSpQDqQsPm8Cjqdh2f2MyrweaxdJDfUQk2pR4aSWgHwLSNwf0Kd
 6Llw5Pdqpk4mW9ycPdAm6OHYiTYnBoenbuHLzECPprhtlOHwBZyUn6N5Dc0B01c8elxbsxBU8oO
 /6/EnburbPbD6ORXVp1ZEhbvuq7AVc/PrQzGfvhNDDbHsdfFxJ643zSAoJfNqQutdLhNxSh1OoM
 YFjCbUXNOUvfzfW6M=
X-Received: by 2002:a05:6000:2484:b0:4dc:87ee:2aa8 with SMTP id
 ffacd0b85a97d-4dc87ee2b03mr9854425f8f.21.1796743911126; 
 Tue, 08 Dec 2026 07:31:51 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4def4e64ad8sm3496682f8f.4.2026.12.08.07.31.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:31:48 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 15:31:47 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I24744f5bc1b036e8abb9c1ec3cca13124aead441
X-Gerrit-Change-Number: 2115
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2115?usp=email>
X-Gerrit-Commit: 7812694d3b53dd0cd7e601682e75b0b53decc551
In-Reply-To: <gerrit.1793747232000.I24744f5bc1b036e8abb9c1ec3cca13124aead441@gerrit.openvpn.net>
References: <gerrit.1793747232000.I24744f5bc1b036e8abb9c1ec3cca13124aead441@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzNzQ3MjMyMDAwLkkyNDc0NGY1YmMxYjAzNmU4YWJiOWMxZWMzY2NhMTMxMjRhZWFkNDQxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <64e53b8dac9f35e1cf46b4a1a1fae02b7161c823-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xaxAb-000000003YP-3drL
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpnserv: let
 workers clean up when stopping on error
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
 openvpn-devel@lists.sourceforge.net, heiko@ist.eigentlich.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============5150395243361310134=="
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5150395243361310134==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="9CSybe5JR18="; charset=UTF-8

--9CSybe5JR18=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2115?usp=3Demail )

Change subject: openvpnserv: let workers cl=
ean up when stopping on error
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E

openvpnserv: let workers clean up when stopping on error

=
If ConnectNamedPipe() or WaitForMultipleObjects() failed, the service
stopp=
ed without waiting for its worker threads, so routes and DNS
settings of ru=
nning connections were left behind=2E The service also
reported a wrong exi=
t code=2E

Signal the workers and wait for them like on a regular stop, and=

report the actual error=2E

Change-Id: I24744f5bc1b036e8abb9c1ec3cca13124a=
ead441
Signed-off-by: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Acked-by: R=
azvan Cojocaru <razvanc@mailbox=2Eorg>
Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2115
Message-Id: <20261207211824=2E19918-1-gert@greenie=
=2Emuc=2Ede>
URL: https://lore=2Ekernel=2Eorg/openvpn-devel/20261207211824=
=2E19918-1-gert@greenie=2Emuc=2Ede
Signed-off-by: Gert Doering <gert@greeni=
e=2Emuc=2Ede>
---
M src/openvpnserv/interactive=2Ec
1 file changed, 16 inse=
rtions(+), 5 deletions(-)




diff --git a/src/openvpnserv/interactive=2Ec =
b/src/openvpnserv/interactive=2Ec
index 4ef4e8b=2E=2E688432e 100644
--- a/s=
rc/openvpnserv/interactive=2Ec
+++ b/src/openvpnserv/interactive=2Ec
@@ -43=
01,7 +4301,7 @@
             }
             else if (connect_error !=3D ERR=
OR_IO_PENDING)
             {
-                MsgToEventLog(M_SYSERR, L"Co=
uld not connect pipe");
+                error =3D MsgToEventLog(M_SYSERR, =
L"Could not connect pipe");
                 break;
             }
        =
 }
@@ -4370,10 +4370,7 @@
             CancelIo(pipe);
             if (err=
or =3D=3D WAIT_FAILED)
             {
-                MsgToEventLog(M_SYSE=
RR, L"WaitForMultipleObjects failed");
-                SetEvent(exit_event=
);
-                /* Give some time for worker threads to exit and then t=
erminate */
-                Sleep(1000);
+                error =3D MsgToE=
ventLog(M_SYSERR, L"WaitForMultipleObjects failed");
                 break=
;
             }
             if (!threads)
@@ -4392,6 +4389,20 @@
        =
 }
     }
 
+    /* Let worker threads undo their changes before stopping *=
/
+    if (threads)
+    {
+        status=2EdwCurrentState =3D SERVICE_STO=
P_PENDING;
+        ReportStatusToSCMgr(service, &status);
+        SetEven=
t(exit_event);
+        /* handles[0] is io_event, the rest are the worker =
threads */
+        if (WaitForMultipleObjects(handle_count - 1, handles + =
1, TRUE, INFINITE) =3D=3D WAIT_FAILED)
+        {
+            Sleep(5000);=
 /* if we can't wait, give some time */
+        }
+    }
+    CloseHandleE=
x(&pipe);
+
 out:
     FreeWaitHandles(handles);
     CloseHandleEx(&io_eve=
nt);

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2115?us=
p=3Demail
To unsubscribe, or for help writing mail filters, visit https://g=
errit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: merged
Gerr=
it-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I24744f5bc1b036=
e8abb9c1ec3cca13124aead441
Gerrit-Change-Number: 2115
Gerrit-PatchSet: 2
Ge=
rrit-Owner: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer: Arne=
 Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru=
 <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Eso=
urceforge=2Enet>

--9CSybe5JR18=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2115?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">openvpnserv: let workers clean up =
when stopping on error<br><br>If ConnectNamedPipe() or WaitForMultipleObjec=
ts() failed, the service<br>stopped without waiting for its worker threads,=
 so routes and DNS<br>settings of running connections were left behind=2E T=
he service also<br>reported a wrong exit code=2E<br><br>Signal the workers =
and wait for them like on a regular stop, and<br>report the actual error=2E=
<br><br>Change-Id: I24744f5bc1b036e8abb9c1ec3cca13124aead441<br>Signed-off-=
by: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt;<br>Acked-by: Razvan Coj=
ocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=
=2Enet/c/openvpn/+/2115<br>Message-Id: &lt;20261207211824=2E19918-1-gert@gr=
eenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ekernel=2Eorg/openvpn-devel/2026=
1207211824=2E19918-1-gert@greenie=2Emuc=2Ede<br>Signed-off-by: Gert Doering=
 &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpnserv/interactive=2E=
c<br>1 file changed, 16 insertions(+), 5 deletions(-)<br><br></pre>
<pre st=
yle=3D"font-family: monospace,monospace; white-space: pre-wrap;"><span>diff=
 --git a/src/openvpnserv/interactive=2Ec b/src/openvpnserv/interactive=2Ec<=
/span><br><span>index 4ef4e8b=2E=2E688432e 100644</span><br><span>--- a/src=
/openvpnserv/interactive=2Ec</span><br><span>+++ b/src/openvpnserv/interact=
ive=2Ec</span><br><span>@@ -4301,7 +4301,7 @@</span><br><span>             =
}</span><br><span>             else if (connect_error !=3D ERROR_IO_PENDING=
)</span><br><span>             {</span><br><span style=3D"color: hsl(0, 100=
%, 40%);">-                MsgToEventLog(M_SYSERR, L&quot;Could not connect=
 pipe&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+      =
          error =3D MsgToEventLog(M_SYSERR, L&quot;Could not connect pipe&q=
uot;);</span><br><span>                 break;</span><br><span>            =
 }</span><br><span>         }</span><br><span>@@ -4370,10 +4370,7 @@</span>=
<br><span>             CancelIo(pipe);</span><br><span>             if (err=
or =3D=3D WAIT_FAILED)</span><br><span>             {</span><br><span style=
=3D"color: hsl(0, 100%, 40%);">-                MsgToEventLog(M_SYSERR, L&q=
uot;WaitForMultipleObjects failed&quot;);</span><br><span style=3D"color: h=
sl(0, 100%, 40%);">-                SetEvent(exit_event);</span><br><span s=
tyle=3D"color: hsl(0, 100%, 40%);">-                /* Give some time for w=
orker threads to exit and then terminate */</span><br><span style=3D"color:=
 hsl(0, 100%, 40%);">-                Sleep(1000);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                error =3D MsgToEventLog(M_SY=
SERR, L&quot;WaitForMultipleObjects failed&quot;);</span><br><span>        =
         break;</span><br><span>             }</span><br><span>            =
 if (!threads)</span><br><span>@@ -4392,6 +4389,20 @@</span><br><span>     =
    }</span><br><span>     }</span><br><span> </span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    /* Let worker threads undo their changes bef=
ore stopping */</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    =
if (threads)</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    {</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+        status=2EdwCu=
rrentState =3D SERVICE_STOP_PENDING;</span><br><span style=3D"color: hsl(12=
0, 100%, 40%);">+        ReportStatusToSCMgr(service, &amp;status);</span><=
br><span style=3D"color: hsl(120, 100%, 40%);">+        SetEvent(exit_event=
);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        /* handle=
s[0] is io_event, the rest are the worker threads */</span><br><span style=
=3D"color: hsl(120, 100%, 40%);">+        if (WaitForMultipleObjects(handle=
_count - 1, handles + 1, TRUE, INFINITE) =3D=3D WAIT_FAILED)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        {</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+            Sleep(5000); /* if we can&#39;t =
wait, give some time */</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+        }</span><br><span style=3D"color: hsl(120, 100%, 40%);">+    }<=
/span><br><span style=3D"color: hsl(120, 100%, 40%);">+    CloseHandleEx(&a=
mp;pipe);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+</span><br=
><span> out:</span><br><span>     FreeWaitHandles(handles);</span><br><span=
>     CloseHandleEx(&amp;io_event);</span><br></pre><p>To view, visit <a hr=
ef=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2115?usp=3Demail">change 2=
115</a>=2E To unsubscribe, or for help writing mail filters, visit <a href=
=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p=
><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscop=
e itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction"><link ite=
mprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2115?usp=
=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div></div>

<=
div style=3D"display:none"> Gerrit-MessageType: merged </div>
<div style=3D=
"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"display:none">=
 Gerrit-Branch: master </div>
<div style=3D"display:none"> Gerrit-Change-Id=
: I24744f5bc1b036e8abb9c1ec3cca13124aead441 </div>
<div style=3D"display:no=
ne"> Gerrit-Change-Number: 2115 </div>
<div style=3D"display:none"> Gerrit-=
PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Owner: Heiko Hund &l=
t;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"display:none"> Gerr=
it-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mai=
lbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel=
 &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--9CSybe5JR18=--


--===============5150395243361310134==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============5150395243361310134==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============5150395243361310134==--

