Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A0C606A31C
	for <openvpn-devel@archiver.kernel.org>; Sun, 29 Nov 2026 19:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LXIm70Za;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=SdcXtxe6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=ELKKJx6m;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=EbEhtY3m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:Date:Sender:To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ah2RCESzkQV6PnxUL5jqWdOG6FeoG+9kfEFoseCx/d0=; b=LXIm70ZaC9b+QiQQCe3+77I044
	AMhd2S+24lq1YoNDruIeZVvOlqk2RJTPr45Vygo9xWmFW1iAnNoZph1m77gpmEp0Ge5QSNNErj5qy
	iNQLiL+gPueSMVmPcAa49oeBbrEYnzX9toDdbDxthLHwWcGCBvR1XIhFCR/dDR91qn/I=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXk9o-000000004LK-2iEt;
	Sun, 29 Nov 2026 19:01:52 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXk9m-000000004L1-2pNY
 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 19:01:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:Date:From:Sender:To:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KddRYcJoFc0Ma0qpcjyn9lUOzggS7Jfh7mirTWw7alw=; b=SdcXtxe6JlXb0HizNdxDKvWSaa
 X2hRsLtso909g+Kh06s+jMWvjMCjXg+/ZbKDGF6fgpIWQHvrznXjgQafJBHdb2V8XHqIv+626OnCL
 O9p77Kr6qPczhnM9yiM/R2h/vb72SYcpH9Mv0SNybvjBGetLREOw5JBOyzjvEPy9xHQk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:Date:From:Sender:
 To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KddRYcJoFc0Ma0qpcjyn9lUOzggS7Jfh7mirTWw7alw=; b=ELKKJx6mJqlgo8rRzR/ROFM7MT
 BNzJsVobW1JkZhGOvegwmFxmxRbrKSePfFMWDxtCb3DnEe+7IcS3RuGhYVtOLsg/jHL9BJCkV3oxe
 925U1Up4sB/a6e3Yp5BpAT3isOICjvJVbhLC+pZmUuE0gUbb8BUBK0+D3uUFysmWhejY=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXk9k-00000000705-08r6 for openvpn-devel@lists.sourceforge.net;
 Sun, 29 Nov 2026 19:01:50 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so5683982f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 29 Nov 2026 11:01:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1795978901; x=1796583701; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=KddRYcJoFc0Ma0qpcjyn9lUOzggS7Jfh7mirTWw7alw=;
 b=EbEhtY3mwGM9R//17TbgabRNYV2OcTrX9YZaLUCL5ETmrw3/G9O9xJX0oTNE9VoqVw
 wbulYC6DsXDSG+avJgFgBlOTLeJH+P4flxEBM2n6LQiofYlVywVHHAJ4WwbpO9VgBV1l
 cd8SDT82V0pbr8U7RztHNWxIkEbHBiPrg2n/LebnSTWVUgL4BEeIXymHLDppP83p2p8x
 prcJ9bkPNBRQUcHi1Pr3lt8Q2OcGM/JZyfikcNEvCvQffOiEaeZfF9v3LUh57dhSuvA/
 k5f4f7GLu3Cmb1SU9qCuuq0sMBdahAghIzuqNUueAaZ8GrEOjDsV5aDQjJoavTZKJcVs
 ksoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795978901; x=1796583701;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:date:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=KddRYcJoFc0Ma0qpcjyn9lUOzggS7Jfh7mirTWw7alw=;
 b=kBT5ZRwp3zBPK0a6DZExP84qsdCvCfN0i3h7GRDHhmhWE6ttZHCylnQgRpgHtdPnMw
 xilVl3EboNXyBc7eS7orhwGOuxQiH3ePalhY9t2d51g3TUREXCxsVe+BTcDy5UHhUhtt
 CSk1dRi1kwb7bEA/7fZvmxOBeGXia/UZqeD+llX9wv7eOLdsW8oW9ag1/cR2dpsBYWg8
 6CeCflewursgMoNNd2q6MJXFF7kjEIvJXDcgfx0yjxKhzgISU04PQ5jEJCP+9FojkENj
 23cVbSqdWVxe2QZzXbP9L/nulzjg7KYpAkmA4CZKdlYlt23zYBlrxisPmlu3jHVqBkPh
 OS+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErExsW4pB/rUIsbT7GFzHThDL0nocpDP163W75I3o9pPwmhnrL2L+AqnC5AX2jZvVdC3VTQEa6qm/P5g4pjW@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+CFz6YatURlZA8ZfmrL1AZ6kNB8BN6kdka6IQda+Lc42jhg4fh
 cSPkU57l2VE9dE4qDxxqOJaM2hwbSVrfFNuSPykAgpalT1voMAGp1kFWtKhwcAj4jjG+J8diLsn
 Xdlds0/OeV5IJWXxs1cIAFOHuvBrc+anXYBRUqcN+CoGDJZSqg5HldFpVGB1e0ouPBh0/
X-Gm-Gg: AZFdTZfmtAGn/tZ4whX5ZkMwr+nXmgnLKpjl1AHChgdJafngBUxkJwbUKKGiQNWBzMx
 LfTrkcaJfJsWum6+SsPnCbdQEZ1HKaKkSD549Cx70R7p75HQ6sMTpkBvjxU86jW1yn8yW4S7O9a
 mYAsGkf4UTnAwmXK9eiR5r/SYuSktvcnZ0z7Eni16NcbHQRoKf7XsjGS180dhPtlx2gkoEBuGLR
 kIQp7R4Mo0cXQvKLv7f4kNBh5swsthwtyTsQ4+eqWZcvbddBEMCxZeGCr66rJ/67nYsDQ6iR+oT
 faANkVK7VEeXLE0Jqn5R7x3KvT4ODZlKV3kJ1zhPi0OOU2e4tplcD18bSPILadQPNFDfN/UGp/e
 NQbzNS/TxysiYpZouVweWDhdQHhGfUyl9XZtSo/2dUK+LcnW2xH3Tz7I7UBX42I0jXElJQLrlOc
 LA+6+ba6PYH4nL/52e0LPeryp1w3tKUninLrcER1N3kBMJvdoiugDsNC/RM2Uxn4hDldK2BkSP8
 qBH+0PzmVqUOb9SofVV/pHx4RxVIBQ3xlQRVqIJ4hEMm+wrj+8DVM4sKMcUHlmqiLYvOBEfPAhR
 b5RzJ0OZJy1u8bHMSsbZ7kc+rMa/VbWWKjbFED56cYax0wBcOYBEwE10RWEIIpIZrJSfROmfQZM
 ZIg8rNZ8GKN8JlcnRfudsFd8YY7RYWxNjCCcQjPgVbbpdrbw/Um5sD+TxwD50NAELucRlcJrDUw
 6eUp3KVnw0CRcza5c=
X-Received: by 2002:a05:6000:2b8e:b0:4a4:7dd0:2177 with SMTP id
 ffacd0b85a97d-4abb55185b5mr37910346f8f.49.1795978901313; 
 Sun, 29 Nov 2026 11:01:41 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6bb989e3sm61341864f8f.52.2026.11.29.11.01.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 11:01:40 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 29 Nov 2026 19:01:40 +0000
Auto-Submitted: auto-generated
X-Gerrit-MessageType: merged
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I056164a3016d62152dfcbd57f75d58534dda8fc8
X-Gerrit-Change-Number: 2113
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2113?usp=email>
X-Gerrit-Commit: 881ad81b30ba2404b5984a03b6d0ec85b8978350
In-Reply-To: <gerrit.1793747232000.I056164a3016d62152dfcbd57f75d58534dda8fc8@gerrit.openvpn.net>
References: <gerrit.1793747232000.I056164a3016d62152dfcbd57f75d58534dda8fc8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzkzNzQ3MjMyMDAwLkkwNTYxNjRhMzAxNmQ2MjE1MmRmY2JkNTdmNzVkNTg1MzRkZGE4ZmM4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <93a00021747febbaeb938fe15a6b77b602c9b789-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 2.0 (++)
X-Headers-End: 1xXk9k-00000000705-08r6
Subject: [Openvpn-devel] [S] Change in openvpn[master]: openvpnserv: report
 error if the pipe cannot be created on start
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
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 heiko@ist.eigentlich.net
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0935756263573730542=="
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,MISSING_HEADERS,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0935756263573730542==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="9pKLVO+Yb+E="; charset=UTF-8

--9pKLVO+Yb+E=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has submitted this change=2E ( https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2113?usp=3Demail )

Change subject: openvpnserv: report error i=
f the pipe cannot be created on start
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

openvpnserv: report error if the pipe cannot be c=
reated on start

If the first pipe instance could not be created, the servi=
ce stopped
with exit code 0, e=2Eg=2E when another process already owned th=
e name=2E

Keep the error code of CreateClientPipeInstance() intact, loggin=
g it
before LocalFree() may change it, and use it as the exit code=2E

Chan=
ge-Id: I056164a3016d62152dfcbd57f75d58534dda8fc8
Signed-off-by: Heiko Hund =
<heiko@ist=2Eeigentlich=2Enet>
Acked-by: Frank Lichtenheld <frank@lichtenhe=
ld=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2113
Messa=
ge-Id: <20261105134724=2E6621-1-gert@greenie=2Emuc=2Ede>
URL: https://www=
=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg40741=2Eht=
ml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpns=
erv/interactive=2Ec
1 file changed, 8 insertions(+), 4 deletions(-)




dif=
f --git a/src/openvpnserv/interactive=2Ec b/src/openvpnserv/interactive=2Ec=

index e94ece3=2E=2E662b4e6 100644
--- a/src/openvpnserv/interactive=2Ec
++=
+ b/src/openvpnserv/interactive=2Ec
@@ -4048,7 +4048,9 @@
     if (!Convert=
StringSecurityDescriptorToSecurityDescriptor(sddlString, SDDL_REVISION_1, &=
sd,
                                                              NULL))
  =
   {
-        MsgToEventLog(M_SYSERR, L"ConvertStringSecurityDescriptorToSe=
curityDescriptor failed=2E");
+        DWORD error =3D
+            MsgToEv=
entLog(M_SYSERR, L"ConvertStringSecurityDescriptorToSecurityDescriptor fail=
ed=2E");
+        SetLastError(error);
         return INVALID_HANDLE_VALUE=
;
     }
 
@@ -4087,14 +4089,15 @@
                                &sa);
  =
   }
 
-    LocalFree(sd);
-
     if (pipe =3D=3D INVALID_HANDLE_VALUE)
   =
  {
-        MsgToEventLog(M_SYSERR, L"Could not create named pipe");
+    =
    DWORD error =3D MsgToEventLog(M_SYSERR, L"Could not create named pipe")=
;
+        LocalFree(sd);
+        SetLastError(error);
         return INV=
ALID_HANDLE_VALUE;
     }
 
+    LocalFree(sd);
     return pipe;
 }
 
@@ -=
4259,6 +4262,7 @@
     pipe =3D CreateClientPipeInstance();
     if (pipe =
=3D=3D INVALID_HANDLE_VALUE)
     {
+        error =3D GetLastError();
    =
     goto out;
     }
 

-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/=
c/openvpn/+/2113?usp=3Demail
To unsubscribe, or for help writing mail filte=
rs, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Messa=
geType: merged
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-=
Id: I056164a3016d62152dfcbd57f75d58534dda8fc8
Gerrit-Change-Number: 2113
Ge=
rrit-PatchSet: 2
Gerrit-Owner: Heiko Hund <heiko@ist=2Eeigentlich=2Enet>
Ge=
rrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: F=
rank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: openvpn-devel <openvp=
n-devel@lists=2Esourceforge=2Enet>

--9pKLVO+Yb+E=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>submitted</strong> this change=2E</p><p><a href=3D"https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2113?usp=3Demail">View Change</a></p><div style=3D"w=
hite-space:pre-wrap"></div><pre class=3D"blocks" style=3D"font-family: mono=
space,monospace; white-space: pre-wrap;">openvpnserv: report error if the p=
ipe cannot be created on start<br><br>If the first pipe instance could not =
be created, the service stopped<br>with exit code 0, e=2Eg=2E when another =
process already owned the name=2E<br><br>Keep the error code of CreateClien=
tPipeInstance() intact, logging it<br>before LocalFree() may change it, and=
 use it as the exit code=2E<br><br>Change-Id: I056164a3016d62152dfcbd57f75d=
58534dda8fc8<br>Signed-off-by: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&=
gt;<br>Acked-by: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt;<br>Gerri=
t URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2113<br>Message-Id: &lt;2=
0261105134724=2E6621-1-gert@greenie=2Emuc=2Ede&gt;<br>URL: https://www=2Ema=
il-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg40741=2Ehtml<br=
>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M sr=
c/openvpnserv/interactive=2Ec<br>1 file changed, 8 insertions(+), 4 deletio=
ns(-)<br><br></pre>
<pre style=3D"font-family: monospace,monospace; white-s=
pace: pre-wrap;"><span>diff --git a/src/openvpnserv/interactive=2Ec b/src/o=
penvpnserv/interactive=2Ec</span><br><span>index e94ece3=2E=2E662b4e6 10064=
4</span><br><span>--- a/src/openvpnserv/interactive=2Ec</span><br><span>+++=
 b/src/openvpnserv/interactive=2Ec</span><br><span>@@ -4048,7 +4048,9 @@</s=
pan><br><span>     if (!ConvertStringSecurityDescriptorToSecurityDescriptor=
(sddlString, SDDL_REVISION_1, &amp;sd,</span><br><span>                    =
                                          NULL))</span><br><span>     {</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-        MsgToEventLog(M_S=
YSERR, L&quot;ConvertStringSecurityDescriptorToSecurityDescriptor failed=2E=
&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        DWO=
RD error =3D</span><br><span style=3D"color: hsl(120, 100%, 40%);">+       =
     MsgToEventLog(M_SYSERR, L&quot;ConvertStringSecurityDescriptorToSecuri=
tyDescriptor failed=2E&quot;);</span><br><span style=3D"color: hsl(120, 100=
%, 40%);">+        SetLastError(error);</span><br><span>         return INV=
ALID_HANDLE_VALUE;</span><br><span>     }</span><br><span> </span><br><span=
>@@ -4087,14 +4089,15 @@</span><br><span>                                &a=
mp;sa);</span><br><span>     }</span><br><span> </span><br><span style=3D"c=
olor: hsl(0, 100%, 40%);">-    LocalFree(sd);</span><br><span style=3D"colo=
r: hsl(0, 100%, 40%);">-</span><br><span>     if (pipe =3D=3D INVALID_HANDL=
E_VALUE)</span><br><span>     {</span><br><span style=3D"color: hsl(0, 100%=
, 40%);">-        MsgToEventLog(M_SYSERR, L&quot;Could not create named pip=
e&quot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        DW=
ORD error =3D MsgToEventLog(M_SYSERR, L&quot;Could not create named pipe&qu=
ot;);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        LocalF=
ree(sd);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        Set=
LastError(error);</span><br><span>         return INVALID_HANDLE_VALUE;</sp=
an><br><span>     }</span><br><span> </span><br><span style=3D"color: hsl(1=
20, 100%, 40%);">+    LocalFree(sd);</span><br><span>     return pipe;</spa=
n><br><span> }</span><br><span> </span><br><span>@@ -4259,6 +4262,7 @@</spa=
n><br><span>     pipe =3D CreateClientPipeInstance();</span><br><span>     =
if (pipe =3D=3D INVALID_HANDLE_VALUE)</span><br><span>     {</span><br><spa=
n style=3D"color: hsl(120, 100%, 40%);">+        error =3D GetLastError();<=
/span><br><span>         goto out;</span><br><span>     }</span><br></pre><=
p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2113=
?usp=3Demail">change 2113</a>=2E To unsubscribe, or for help writing mail f=
ilters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demai=
l">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailM=
essage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/=
ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2113?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chang=
e"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: merged <=
/div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div styl=
e=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none=
"> Gerrit-Change-Id: I056164a3016d62152dfcbd57f75d58534dda8fc8 </div>
<div =
style=3D"display:none"> Gerrit-Change-Number: 2113 </div>
<div style=3D"dis=
play:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-O=
wner: Heiko Hund &lt;heiko@ist=2Eeigentlich=2Enet&gt; </div>
<div style=3D"=
display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld=
 &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit=
-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

=
</body></html>
--9pKLVO+Yb+E=--


--===============0935756263573730542==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0935756263573730542==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0935756263573730542==--

