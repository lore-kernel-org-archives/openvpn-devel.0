Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6FA1606A687
	for <openvpn-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=F1z/CJZ6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=R3vCkGXU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iU/gZXZH;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=f8FfYdzJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yd0CdQcYrbRw3C3iziQTNg94+OCGPc5b4q4apCpuK8A=; b=F1z/CJZ6J+GrV2QUsDpxKsbRbt
	r/dBjsuneU8f0wnpNvZ0n0frTWSFLJpKjT6uUau8CbWzgZVeQLTNqN96ZGZzxsaMTTdzWTonkJd9q
	JX5OG0gDm2GLtCsO8aILAUgHrU/MZJFGIkPeyDphXwp0NGTw0hVe80bN+XWHPy7TiDr8=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xaxAZ-000000000qA-1btP;
	Tue, 08 Dec 2026 15:31:55 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xaxAX-000000000pt-2DnE
 for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 15:31:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=q4ZHlXLLp5U64TvnNqNeH6cMhTOZuoLvxMVB9/t3tAE=; b=R3vCkGXUvL4BbYfE2SkE3xoZin
 bpzrYCcf2I+LHrS2TMEqaXLdlwqRVCqygVVbejmzllz15r/5Yx2jnv/uLpLVF59RVmxc4fJDIhaw/
 DEu0Tlh4T3wZ7wOv0vaR4IHgYxtVcr3L0jl55ckpO+HA4SEehEBYjTPaVxUazggxqFSA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=q4ZHlXLLp5U64TvnNqNeH6cMhTOZuoLvxMVB9/t3tAE=; b=iU/gZXZHGJuwk1ZGAwR8CnYHqp
 BDwMlskffl8Fw3TMLTZP2g7o7eiEIWYXo3vz+wGVHlKN28jsWogyZLuSHkRgfLCRHsPYQAlqPi+E8
 /iSQv4jhW+8zNkGj1VyzkXRUiPt++hmUxdwh3q0JxkEsImhE2ant2MqB4L36KwOBa5mQ=;
Received: from mail-wr1-f52.google.com ([209.85.221.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaxAV-000000003YE-2ioZ for openvpn-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 15:31:53 +0000
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso617464f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 08 Dec 2026 07:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796743905; x=1797348705; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=q4ZHlXLLp5U64TvnNqNeH6cMhTOZuoLvxMVB9/t3tAE=;
 b=f8FfYdzJCwqMwEDgNp0CnqLSPGIAOsp7YxKNbZzKNfm3A4x3F6BelJU87+JRPXaLRN
 t87BEWzTq0y3/anVWdkudTbs0UBKxYZ3rkggYRnNzO4Vz0kEISPpn4zqafBqy9vBvfGj
 pvc5Ds8jUJeCZAz+7n87nf9A+9Zo+CcYYPh3uTvKiVqe9TDREwYrhBwS2wew4dK3LiCe
 pdRTSdgfNkgaBMlXhYpo7GsHEWGYGyHu0mmuR140PGWD7He/2HeF3vKDk42Xzm+u3aOt
 iBJBneKYc8v5q2sea/55f5/ZGDEQaoSCxWehDKJWDrgAi9T/fraZKB/xNclDgM1expuZ
 nI6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796743905; x=1797348705;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=q4ZHlXLLp5U64TvnNqNeH6cMhTOZuoLvxMVB9/t3tAE=;
 b=qsNesT1ZyLu1x06x/LlpjcxfxpQEL3CDHthrWCC78eBMjWjdVZxV2f4a+Lrp9vJcWI
 K9f/8GCCMprSgafXgvjIJ3vxQh+hthTAXhAj3A4/5QMuwh0l6f4NLwYE1Hcvhned/RUT
 s2xK9zVmlA5PYTEf/Vt/Qo+m3bGoD/ESOWf/sv/7Z7EcdthmK+fFbMJICXFz0EdWlDhJ
 2u7sAUKIznqiO/pfyb/D+DJA/wNER8uHAdKzqVBqDC4pkPW+WaBxzys6Ln9eec8YSTgJ
 ptAYjDxyx7ocKZl0ikR/stXCymPsdILowhJfQJCHuNFnxrRSmCba4aUDUQVbFkVmrQdd
 3y2Q==
X-Gm-Message-State: AB4q+uGwlTMo8v2j5ePkJxitYaCoF7PgzQgLcm5wy6xzB64+30+3vUom
 ph0exgTgMZHAQ42jp5uXKMEDW2QNFGBpjy2aFGxVHzXTS5zpVXaD3iaUmi1lQEW+rnk+sSxxKuc
 4M9Hp4SvTI/VaKksCf+rsAp7nOqu2orffRmEt/W/DRft9QJ9zWrd6bvZmTVDbugmrNhgb
X-Gm-Gg: AZFdTZffGeuFl+D521+MANNwUJgzjHqnZKoUxvDaX9ZZhf0soageoPPni7EUJkH7fjH
 uUtZXbfcqMDzSuZfi5JQcv8sD5ItQOYi+LB3ajdt6oKbvlBQEU0ZIxmLuk9Sl/3dDZnEwKGMZ9W
 etxKoC1z5w1nAXC7j8rQcrNIvv4Y8wv5J3ieXYhGH3ElXTuK0XWAiX1ksCw7YKbESSCHCHqpgyD
 D/CaI8eTO6Eg4JdSu7REiVEjtDu6X2GuuZDCnVLjiXVqkzpLvI1HW927GE1WPc7SAQR+GwICoi2
 NiJ15Sds//S1IMVYkBQOuODGkI/20akdBsx7G9Nd4riXrQHTObhO79t99sXGRaLgEZPnGQRSpfD
 //WXYTeXbxctVRspiKyfnawdOVbRadfe3BP+DM53K0VZyp+BPF1n12CswbZLxk/4IJnKXh/ssjT
 YE4db97RE/gkD8E3MHLCXfdYFuEazLL0WqwkHFJkAhv3KPliAVDcIu8+fj06PaUG5QUNLBM/T42
 LOaKb1KQi/tYrlLpd0FgHtcsVaQ5WIrFm5eXvyRerZEc/IJqdlPV8utKi3D9QBFSc2A9nvCfx40
 Ry8cPXrKK9d8kW/D2v4jb5ojvU0Yoih+9kiMMi9QqMrztkVj+80E2Jnv5+GeC+NY3y9gn6zHgtm
 J5sp98tVDvPU9lcR7r+VuK91tVfJcOU5qtW48T7zmdgnnhRn5oKL++Gqpt0IyQ2jpz0ATeDxTAM
 g8JcnoT6lAi8nlQgY=
X-Received: by 2002:a05:6000:2306:b0:48e:6651:5956 with SMTP id
 ffacd0b85a97d-4dd725e1ffamr7430831f8f.0.1796743904838; 
 Tue, 08 Dec 2026 07:31:44 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d168a63852sm31630398f8f.0.2026.12.08.07.31.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:31:42 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 8 Dec 2026 15:31:40 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I24744f5bc1b036e8abb9c1ec3cca13124aead441
X-Gerrit-Change-Number: 2115
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2115?usp=email>
X-Gerrit-Commit: 7812694d3b53dd0cd7e601682e75b0b53decc551
In-Reply-To: <gerrit.1793747232000.I24744f5bc1b036e8abb9c1ec3cca13124aead441@gerrit.openvpn.net>
References: <gerrit.1793747232000.I24744f5bc1b036e8abb9c1ec3cca13124aead441@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzNzQ3MjMyMDAwLkkyNDc0NGY1YmMxYjAzNmU4YWJiOWMxZWMzY2NhMTMxMjRhZWFkNDQxQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <64e53b8dac9f35e1cf46b4a1a1fae02b7161c823-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xaxAV-000000003YE-2ioZ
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
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============8072256737515346991=="
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8072256737515346991==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="YvZeSw2yANw="; charset=UTF-8

--YvZeSw2yANw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#2) to the change originally cre=
ated by Heiko Hund=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2115?usp=
=3Demail )

The following approvals got outdated and were removed:
Code-Rev=
iew+2 by R=C4=83zvan Cojocaru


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


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/o=
penvpn refs/changes/15/2115/2

diff --git a/src/openvpnserv/interactive=2Ec=
 b/src/openvpnserv/interactive=2Ec
index 4ef4e8b=2E=2E688432e 100644
--- a/=
src/openvpnserv/interactive=2Ec
+++ b/src/openvpnserv/interactive=2Ec
@@ -4=
301,7 +4301,7 @@
             }
             else if (connect_error !=3D ER=
ROR_IO_PENDING)
             {
-                MsgToEventLog(M_SYSERR, L"C=
ould not connect pipe");
+                error =3D MsgToEventLog(M_SYSERR,=
 L"Could not connect pipe");
                 break;
             }
       =
  }
@@ -4370,10 +4370,7 @@
             CancelIo(pipe);
             if (er=
ror =3D=3D WAIT_FAILED)
             {
-                MsgToEventLog(M_SYS=
ERR, L"WaitForMultipleObjects failed");
-                SetEvent(exit_even=
t);
-                /* Give some time for worker threads to exit and then =
terminate */
-                Sleep(1000);
+                error =3D MsgTo=
EventLog(M_SYSERR, L"WaitForMultipleObjects failed");
                 brea=
k;
             }
             if (!threads)
@@ -4392,6 +4389,20 @@
       =
  }
     }
 
+    /* Let worker threads undo their changes before stopping =
*/
+    if (threads)
+    {
+        status=2EdwCurrentState =3D SERVICE_ST=
OP_PENDING;
+        ReportStatusToSCMgr(service, &status);
+        SetEve=
nt(exit_event);
+        /* handles[0] is io_event, the rest are the worker=
 threads */
+        if (WaitForMultipleObjects(handle_count - 1, handles +=
 1, TRUE, INFINITE) =3D=3D WAIT_FAILED)
+        {
+            Sleep(5000)=
; /* if we can't wait, give some time */
+        }
+    }
+    CloseHandle=
Ex(&pipe);
+
 out:
     FreeWaitHandles(handles);
     CloseHandleEx(&io_ev=
ent);

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2115?u=
sp=3Demail
To unsubscribe, or for help writing mail filters, visit https://=
gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: newpatchse=
t
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I24744f5b=
c1b036e8abb9c1ec3cca13124aead441
Gerrit-Change-Number: 2115
Gerrit-PatchSet=
: 2
Gerrit-Owner: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Gerrit-Reviewer=
: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Co=
jocaru <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@list=
s=2Esourceforge=2Enet>

--YvZeSw2yANw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #2</strong> to the change originally created by Heik=
o Hund=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2115?=
usp=3Demail">View Change</a></p><p>The following approvals got outdated and=
 were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=3D"block=
s" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">openv=
pnserv: let workers clean up when stopping on error<br><br>If ConnectNamedP=
ipe() or WaitForMultipleObjects() failed, the service<br>stopped without wa=
iting for its worker threads, so routes and DNS<br>settings of running conn=
ections were left behind=2E The service also<br>reported a wrong exit code=
=2E<br><br>Signal the workers and wait for them like on a regular stop, and=
<br>report the actual error=2E<br><br>Change-Id: I24744f5bc1b036e8abb9c1ec3=
cca13124aead441<br>Signed-off-by: Heiko Hund &lt;heiko@ist=2Eeigentlich=2En=
et&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Gerrit=
 URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2115<br>Message-Id: &lt;20=
261207211824=2E19918-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://lore=2Ek=
ernel=2Eorg/openvpn-devel/20261207211824=2E19918-1-gert@greenie=2Emuc=2Ede<=
br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M =
src/openvpnserv/interactive=2Ec<br>1 file changed, 16 insertions(+), 5 dele=
tions(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace=
,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:2=
9418/openvpn refs/changes/15/2115/2</pre><pre style=3D"font-family: monospa=
ce,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpnserv/in=
teractive=2Ec b/src/openvpnserv/interactive=2Ec</span><br><span>index 4ef4e=
8b=2E=2E688432e 100644</span><br><span>--- a/src/openvpnserv/interactive=2E=
c</span><br><span>+++ b/src/openvpnserv/interactive=2Ec</span><br><span>@@ =
-4301,7 +4301,7 @@</span><br><span>             }</span><br><span>         =
    else if (connect_error !=3D ERROR_IO_PENDING)</span><br><span>         =
    {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                =
MsgToEventLog(M_SYSERR, L&quot;Could not connect pipe&quot;);</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                error =3D MsgToEv=
entLog(M_SYSERR, L&quot;Could not connect pipe&quot;);</span><br><span>    =
             break;</span><br><span>             }</span><br><span>        =
 }</span><br><span>@@ -4370,10 +4370,7 @@</span><br><span>             Canc=
elIo(pipe);</span><br><span>             if (error =3D=3D WAIT_FAILED)</spa=
n><br><span>             {</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                MsgToEventLog(M_SYSERR, L&quot;WaitForMultipleObjects =
failed&quot;);</span><br><span style=3D"color: hsl(0, 100%, 40%);">-       =
         SetEvent(exit_event);</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-                /* Give some time for worker threads to exit and t=
hen terminate */</span><br><span style=3D"color: hsl(0, 100%, 40%);">-     =
           Sleep(1000);</span><br><span style=3D"color: hsl(120, 100%, 40%)=
;">+                error =3D MsgToEventLog(M_SYSERR, L&quot;WaitForMultipl=
eObjects failed&quot;);</span><br><span>                 break;</span><br><=
span>             }</span><br><span>             if (!threads)</span><br><s=
pan>@@ -4392,6 +4389,20 @@</span><br><span>         }</span><br><span>     =
}</span><br><span> </span><br><span style=3D"color: hsl(120, 100%, 40%);">+=
    /* Let worker threads undo their changes before stopping */</span><br><=
span style=3D"color: hsl(120, 100%, 40%);">+    if (threads)</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    {</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+        status=2EdwCurrentState =3D SERVICE_STOP=
_PENDING;</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        Re=
portStatusToSCMgr(service, &amp;status);</span><br><span style=3D"color: hs=
l(120, 100%, 40%);">+        SetEvent(exit_event);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        /* handles[0] is io_event, the rest =
are the worker threads */</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+        if (WaitForMultipleObjects(handle_count - 1, handles + 1, TRU=
E, INFINITE) =3D=3D WAIT_FAILED)</span><br><span style=3D"color: hsl(120, 1=
00%, 40%);">+        {</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+            Sleep(5000); /* if we can&#39;t wait, give some time */</spa=
n><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+    }</span><br><span style=3D"col=
or: hsl(120, 100%, 40%);">+    CloseHandleEx(&amp;pipe);</span><br><span st=
yle=3D"color: hsl(120, 100%, 40%);">+</span><br><span> out:</span><br><span=
>     FreeWaitHandles(handles);</span><br><span>     CloseHandleEx(&amp;io_=
event);</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/c/openvpn/+/2115?usp=3Demail">change 2115</a>=2E To unsubscribe, o=
r for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/2115?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerrit-Pr=
oject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </=
div>
<div style=3D"display:none"> Gerrit-Change-Id: I24744f5bc1b036e8abb9c1=
ec3cca13124aead441 </div>
<div style=3D"display:none"> Gerrit-Change-Number=
: 2115 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<div s=
tyle=3D"display:none"> Gerrit-Owner: Heiko Hund &lt;heiko@ist=2Eeigentlich=
=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwab=
e &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Ge=
rrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>

</body></html>
--YvZeSw2yANw=--


--===============8072256737515346991==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============8072256737515346991==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============8072256737515346991==--

